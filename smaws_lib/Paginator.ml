(** A paginated operation as data: the operation, and how a page's output gives the input of the
    next page. Generated for the operations with the [smithy.api#paginated] trait (an operation
    module's [paginator]); {!Runner} fetches the pages.

    As in the AWS SDKs, pagination stops after an error, when the output has no next token or an
    empty one, or when the next token is the one just sent (some services repeat the last token
    rather than omitting it). *)

type ('input, 'output, 'error) t = {
  operation : ('input, 'output, 'error) Operation.t;
  next : 'input -> 'output -> 'input option;
      (** The input of the next page, from the previous input and its output; [None] after the last
          page *)
}
