# -----------------------------------------------------------------------------
# Input validation helpers
# -----------------------------------------------------------------------------

#' @keywords internal
#' @noRd
assert_string <- function(x, arg = rlang::caller_arg(x), null_ok = FALSE, call = rlang::caller_env()) {
  if (null_ok && is.null(x)) return(invisible(x))
  if (!is.character(x) || length(x) != 1 || is.na(x) || !nzchar(x)) {
    cli::cli_abort("{.arg {arg}} must be a single non-empty string.", call = call)
  }
  invisible(x)
}

#' @keywords internal
#' @noRd
assert_character <- function(x, arg = rlang::caller_arg(x), null_ok = FALSE, call = rlang::caller_env()) {
  if (null_ok && is.null(x)) return(invisible(x))
  if (!is.character(x) || length(x) == 0 || anyNA(x)) {
    cli::cli_abort("{.arg {arg}} must be a character vector without missing values.", call = call)
  }
  invisible(x)
}

#' @keywords internal
#' @noRd
assert_flag <- function(x, arg = rlang::caller_arg(x), null_ok = FALSE, call = rlang::caller_env()) {
  if (null_ok && is.null(x)) return(invisible(x))
  if (!is.logical(x) || length(x) != 1 || is.na(x)) {
    cli::cli_abort("{.arg {arg}} must be {.code TRUE} or {.code FALSE}.", call = call)
  }
  invisible(x)
}

#' @keywords internal
#' @noRd
assert_number <- function(x, arg = rlang::caller_arg(x), null_ok = FALSE, positive = FALSE,
                          call = rlang::caller_env()) {
  if (null_ok && is.null(x)) return(invisible(x))
  if (!is.numeric(x) || length(x) != 1 || is.na(x) || (positive && x <= 0)) {
    what <- if (positive) "a single positive number" else "a single number"
    cli::cli_abort("{.arg {arg}} must be {what}.", call = call)
  }
  invisible(x)
}

#' @keywords internal
#' @noRd
assert_function <- function(x, arg = rlang::caller_arg(x), call = rlang::caller_env()) {
  if (!is.function(x)) {
    cli::cli_abort("{.arg {arg}} must be a function, not {.obj_type_friendly {x}}.", call = call)
  }
  invisible(x)
}

#' Check that `x` is a gee object, optionally of a given Earth Engine type
#' @keywords internal
#' @noRd
assert_gee <- function(x, type = NULL, arg = rlang::caller_arg(x), call = rlang::caller_env()) {
  if (!is_gee(x)) {
    cli::cli_abort(
      "{.arg {arg}} must be an Earth Engine object, not {.obj_type_friendly {x}}.",
      call = call
    )
  }
  if (!is.null(type) && !any(gee_class_chain(x) %in% type)) {
    cli::cli_abort(
      "{.arg {arg}} must be an Earth Engine {.or {.cls {type}}}, not {.cls {gee_type(x)}}.",
      call = call
    )
  }
  invisible(x)
}
