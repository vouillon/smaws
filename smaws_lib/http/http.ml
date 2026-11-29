include Http_types

module type Client_intf = Http_client_intf.S

module type Client = sig
  include Client_intf

  val make : unit -> t
end
