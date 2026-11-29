(** Types shared by the generated smoke test cases ([smoke_cases.ml]) and their runner. *)

open Smaws_Lib

type outcome = Pass | Fail of string
type expectation = Success | Failure of string option  (** the expected error, when named *)

module type BACKEND = sig
  type 'a io

  val map : ('a -> 'b) -> 'a io -> 'b io

  val call :
    Config.t ->
    ('input, 'output, ([> `HttpError of Http.http_failure ] as 'error)) Operation.t ->
    'input ->
    ('output Response.t, 'error * Response.metadata) result io
end

type 'run case = {
  service : string;
  id : string;
  operation : string;
  region : string option;
  use_dualstack : bool;
  use_fips : bool;
  uri : string option;
  expectation : expectation;
  run : Config.t -> 'run;
}

let mentions haystack needle =
  let n = String.length needle in
  let rec loop i =
    i + n <= String.length haystack && (String.sub haystack i n = needle || loop (i + 1))
  in
  loop 0
