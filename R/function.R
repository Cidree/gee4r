# -----------------------------------------------------------------------------
# User-defined functions (R closures -> Earth Engine function definitions)
#
# Port of `customfunction.py`: the R function is called with placeholder
# variables, and the resulting expression becomes the function body. The
# argument names are generated deterministically from the number of nested
# function definitions in the body (`_MAPPING_VAR_<n>_<i>`), so the same R
# code always produces the same expression (and nested functions get distinct
# names).
# -----------------------------------------------------------------------------

#' Create an Earth Engine function from an R function
#'
#' @param fn An R function. Its arguments receive placeholder Earth Engine
#'   objects; it must return an Earth Engine object (or a value that can be
#'   encoded).
#' @param arg_types Character vector with the Earth Engine type of each
#'   argument (defaults to `"Object"`).
#' @keywords internal
#' @noRd
gee_function <- function(fn, arg_types = NULL, call = rlang::caller_env()) {
  assert_function(fn, call = call)
  fmls <- formals(fn)
  if ("..." %in% names(fmls)) {
    cli::cli_abort("Functions passed to Earth Engine cannot use {.code ...} arguments.", call = call)
  }
  n_args <- length(fmls)
  arg_types <- arg_types %||% rep("Object", n_args)
  if (length(arg_types) != n_args) {
    cli::cli_abort(
      "The function must take {length(arg_types)} argument{?s}, not {n_args}.",
      call = call
    )
  }

  make_vars <- function(names) {
    lapply(seq_len(n_args), function(i) gee_new(arg_types[[i]], node_variable(names[[i]])))
  }

  # First call: unnamed variables, to count the nested function definitions.
  body <- do.call(fn, make_vars(vector("list", n_args)))
  if (is.null(body)) {
    cli::cli_abort("User-defined functions must return a value.", call = call)
  }
  counted <- gee_encode(body, unbound_name = "<unbound>")
  base_name <- sprintf("_MAPPING_VAR_%d_", count_functions(counted))
  arg_names <- paste0(base_name, seq_len(n_args) - 1L)

  # Second call: named variables.
  body <- do.call(fn, make_vars(as.list(arg_names)))
  gee_new("Function", node_function(arg_names, body))
}
