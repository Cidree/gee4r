# -----------------------------------------------------------------------------
# Calling server algorithms
# -----------------------------------------------------------------------------

#' Call any Earth Engine algorithm by name
#'
#' Builds a lazy call to a server-side algorithm. Arguments can be given by
#' position (in the order of the algorithm's signature) or by name, using
#' either the API names (`bandSelectors`) or their snake_case version
#' (`band_selectors`). Arguments are promoted to the types the algorithm
#' expects (e.g. a string becomes an `Image` when an image is expected).
#'
#' Algorithms that are not in the signature list shipped with gee4r (e.g.
#' added to Earth Engine after this version was released) are looked up in
#' the live list of the current session, so they can be used right away.
#'
#' @param name Algorithm name, e.g. `"Image.select"`.
#' @param ... Arguments of the algorithm.
#'
#' @returns A lazy Earth Engine object of the algorithm's return type.
#' @family low-level
#' @export
#' @examples
#' gee_call("Image.select", "USGS/SRTMGL1_003", list("elevation"))
gee_call <- function(name, ...) {
  assert_string(name)
  gee_apply(name, list(...))
}

#' List available Earth Engine algorithms
#'
#' Lists the algorithms of the signature snapshot shipped with gee4r, with
#' the R function that calls each of them.
#'
#' @param pattern Optional regular expression to filter algorithm names.
#' @param hidden Logical. Include hidden (internal) algorithms?
#'
#' @returns A data frame with columns `name`, `returns`, `r_function`,
#'   `deprecated` and `description`.
#' @family low-level
#' @export
#' @examples
#' gee_algorithms("^Image\\.reduce")
gee_algorithms <- function(pattern = NULL, hidden = FALSE) {
  assert_string(pattern, null_ok = TRUE)
  assert_flag(hidden)
  algs <- .gee_api$algorithms
  out <- data.frame(
    name = names(algs),
    returns = vapply(algs, function(a) a$returns, character(1)),
    r_function = vapply(algs, function(a) a$r_function %||% NA_character_, character(1)),
    deprecated = vapply(algs, function(a) isTRUE(a$deprecated), logical(1)),
    hidden = vapply(algs, function(a) isTRUE(a$hidden), logical(1)),
    description = vapply(algs, function(a) a$description %||% "", character(1)),
    row.names = NULL,
    stringsAsFactors = FALSE
  )
  if (!hidden) out <- out[!out$hidden, , drop = FALSE]
  if (!is.null(pattern)) out <- out[grepl(pattern, out$name), , drop = FALSE]
  out$hidden <- NULL
  rownames(out) <- NULL
  out
}

#' Signature of an algorithm (snapshot first, then the live list)
#' @keywords internal
#' @noRd
gee_signature <- function(name, call = rlang::caller_env()) {
  sig <- .gee_api$algorithms[[name]]
  if (!is.null(sig)) return(sig)
  live <- gee_live_algorithms()
  sig <- live[[name]]
  if (!is.null(sig)) return(sig)
  cli::cli_abort(
    c(
      "Unknown Earth Engine algorithm {.val {name}}.",
      "i" = if (is.null(live)) "Call {.fn gee_initialize} to also search the live algorithm list."
    ),
    call = call
  )
}

#' Call an algorithm with positional and/or named arguments
#'
#' Positional arguments are matched to the signature in order (like the
#' Python client's `nameArgs`); names can be API names or snake_case.
#' @keywords internal
#' @noRd
gee_apply <- function(name, args, call = rlang::caller_env()) {
  sig <- gee_signature(name, call = call)
  spec <- sig$args
  arg_names <- vapply(spec, function(a) a$name, character(1))
  nms <- names(args) %||% rep("", length(args))
  nms[is.na(nms)] <- ""
  positional <- which(!nzchar(nms))
  if (length(positional) > length(arg_names)) {
    cli::cli_abort(
      "Too many arguments ({length(positional)}) for {.val {name}}, which takes {length(arg_names)}.",
      call = call
    )
  }
  nms[positional] <- arg_names[seq_along(positional)]
  nms <- vapply(nms, function(n) resolve_arg_name(n, arg_names), character(1), USE.NAMES = FALSE)
  if (anyDuplicated(nms)) {
    dup <- unique(nms[duplicated(nms)])
    cli::cli_abort("{.val {name}}: argument{?s} {.arg {dup}} given more than once.", call = call)
  }
  names(args) <- nms
  gee_invoke_list(name, args, call = call)
}

#' Map a user-supplied argument name to the API name
#' @keywords internal
#' @noRd
resolve_arg_name <- function(n, arg_names) {
  if (n %in% arg_names) return(n)
  camel <- to_camel(sub("_$", "", n))
  if (camel %in% arg_names) return(camel)
  n
}

#' Invoke an algorithm with arguments named with the API names
#'
#' Used by the generated functions.
#' @keywords internal
#' @noRd
gee_invoke <- function(name, ...) {
  gee_invoke_list(name, list(...), call = rlang::caller_env())
}

#' @keywords internal
#' @noRd
gee_invoke_list <- function(name, args, call = rlang::caller_env()) {
  sig <- gee_signature(name, call = call)
  spec <- sig$args
  arg_names <- vapply(spec, function(a) a$name, character(1))

  unknown <- setdiff(names(args), arg_names)
  if (length(unknown) > 0) {
    cli::cli_abort(
      c(
        "{.val {name}}: unknown argument{?s} {.arg {unknown}}.",
        "i" = "Valid arguments: {.arg {arg_names}}."
      ),
      call = call
    )
  }

  if (isTRUE(sig$deprecated)) {
    cli::cli_warn(
      c(
        "{.val {name}} is deprecated.",
        "i" = sig$deprecation_reason %||% NULL
      ),
      .frequency = "once",
      .frequency_id = paste0("gee4r-deprecated-", name)
    )
  }

  promoted <- list()
  for (a in spec) {
    if (!a$name %in% names(args)) {
      if (!isTRUE(a$optional)) {
        cli::cli_abort(
          "Required argument {.arg {a$name}} is missing in the call to {.val {name}}.",
          call = call
        )
      }
      next
    }
    value <- args[[a$name]]
    # An explicit NULL is dropped, as `None` is in the Python client.
    if (is.null(value)) next
    promoted[[a$name]] <- gee_promote(value, a$type, call = call)
  }

  out_type <- result_type(sig$returns, promoted[[arg_names[1]]])
  gee_new(out_type, node_invocation(name, promoted))
}

#' Return type of an invocation
#'
#' Algorithms on generic types keep the more specific class of their first
#' argument, as the Python client does with `_cast()`: `Collection.filter()`
#' on an `ImageCollection` returns an `ImageCollection`, and `Element.set()`
#' on an `Image` returns an `Image`.
#' @keywords internal
#' @noRd
result_type <- function(returns, first) {
  base <- gee_base_type(returns)
  if (!is_gee(first)) return(returns)
  first_type <- gee_type(first)
  if (base %in% c("FeatureCollection", "Collection") &&
        first_type %in% c("ImageCollection", "FeatureCollection")) {
    return(first_type)
  }
  if (base == "Element" && first_type %in% c("Image", "Feature")) {
    return(first_type)
  }
  returns
}

#' Live algorithm list of the current session (fetched once)
#' @keywords internal
#' @noRd
gee_live_algorithms <- function() {
  if (!is.null(.gee_env$live_algorithms)) return(.gee_env$live_algorithms)
  if (!gee_is_initialized()) return(NULL)
  resp <- tryCatch(gee_fetch_algorithms(), error = function(e) NULL)
  if (is.null(resp)) return(NULL)
  .gee_env$live_algorithms <- parse_algorithms(resp)
  .gee_env$live_algorithms
}

#' Convert a `projects.algorithms.list` response to the internal format
#' @keywords internal
#' @noRd
parse_algorithms <- function(x) {
  algs <- x$algorithms %||% list()
  out <- lapply(algs, function(a) {
    list(
      returns = a$returnType %||% "",
      args = lapply(a$arguments %||% list(), function(g) {
        list(
          name = g$argumentName,
          type = g$type %||% "Object",
          optional = isTRUE(g$optional)
        )
      }),
      hidden = isTRUE(a$hidden),
      deprecated = isTRUE(a$deprecated),
      deprecation_reason = a$deprecationReason
    )
  })
  names(out) <- sub("^algorithms/", "", vapply(algs, function(a) a$name, character(1)))
  out
}
