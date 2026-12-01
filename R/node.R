# -----------------------------------------------------------------------------
# Expression nodes
#
# Every Earth Engine object holds one node describing how it is computed:
# - invocation: a server algorithm (or a computed function) applied to args;
# - constant:   a client-side value (number, string, list, dictionary);
# - variable:   a placeholder argument inside a user function (map/iterate);
# - function:   a user-defined function (argument names + body).
# -----------------------------------------------------------------------------

#' @keywords internal
#' @noRd
new_node <- function(kind, ...) {
  structure(list(kind = kind, ...), class = "gee_node")
}

#' @param fn Algorithm name (string) or a gee `Function` object.
#' @param args Named list of arguments (gee objects or R values). `NULL`
#'   entries are dropped at serialization time.
#' @keywords internal
#' @noRd
node_invocation <- function(fn, args = list()) {
  new_node("invocation", fn = fn, args = args)
}

#' @keywords internal
#' @noRd
node_constant <- function(value) {
  new_node("constant", value = value)
}

#' @param name Variable name, or `NULL` for a not-yet-named placeholder.
#' @keywords internal
#' @noRd
node_variable <- function(name = NULL) {
  new_node("variable", name = name)
}

#' @keywords internal
#' @noRd
node_function <- function(arg_names, body) {
  new_node("function", arg_names = arg_names, body = body)
}
