open Import

module Log =
  (val Logs.src_log
         (Logs.Src.create "Smaws_Lib.http.pool" ~doc:"Smaws_Lib Http connection pool implementation")
      : Logs.LOG)

module type ConnectionType = sig
  type connection_info
  type connection

  val connection_info_to_string : connection_info -> string

  val connect :
    ?timeout:float ->
    info:connection_info ->
    sw:Eio.Switch.t ->
    < net : [> [ `Generic | `Unix ] Eio.Net.ty ] Eio.Resource.t
    ; mono_clock : [> Eio.Time.Mono.ty ] Eio.Time.Mono.t
    ; .. > ->
    connection

  val shutdown : connection -> unit Eio.Promise.t
  val is_valid : connection -> bool
end

module type S = sig
  type client
  type client_info
  type connection
  type t

  val make : timeout:float -> sw:Eio.Switch.t -> t
  val client : connection -> client

  val run_in_connection :
    pool:t ->
    info:client_info ->
    < net : [> [ `Generic | `Unix ] Eio.Net.ty ] Eio.Resource.t
    ; mono_clock : [> Eio.Time.Mono.ty ] Eio.Time.Mono.t
    ; .. > ->
    (connection -> 'a) ->
    'a
end

module Make (Connection : ConnectionType) :
  S with type client_info = Connection.connection_info and type client = Connection.connection =
struct
  type client = Connection.connection
  type client_info = Connection.connection_info
  type connection = { client : client }

  type t = {
    sw : Eio.Switch.t;
    timeout : float;
    connections : connection Eio.Pool.t StringHash.t;
    mutex : Mutex.t;
  }

  let make ~timeout ~sw =
    { sw; timeout; connections = StringHash.create 5; mutex = Mutex.create () }

  let client connection = connection.client

  let create_pool ~timeout ~sw ~info env =
    Eio.Pool.create
      ~validate:(fun connection -> Connection.is_valid connection.client)
      ~dispose:(fun connection ->
        try Eio.Promise.await (Connection.shutdown connection.client) with _ -> ())
      50
      (fun () -> { client = Connection.connect ~timeout ~info ~sw env })

  let run_in_connection ~pool ~info env executor =
    let info_id = Connection.connection_info_to_string info in
    let connections =
      Mutex.protect pool.mutex (fun () ->
          match StringHash.find_opt pool.connections info_id with
          | Some connections -> connections
          | None ->
              let connections = create_pool ~timeout:pool.timeout ~sw:pool.sw ~info env in
              StringHash.replace pool.connections info_id connections;
              connections)
    in
    Eio.Pool.use connections executor
end
