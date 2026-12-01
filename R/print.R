# -----------------------------------------------------------------------------
# Printing (offline: shows the expression, never calls the server)
# -----------------------------------------------------------------------------

# Wrapped in local() so that the replacement call does not create `print` and
# `format` bindings in the namespace (which would break S3 registration).
local({
  S7::method(print, ComputedObject) <- function(x, ...) {
    cat(format_gee(x), sep = "\n")
    invisible(x)
  }
  S7::method(format, ComputedObject) <- function(x, ...) {
    format_gee(x)
  }
})

#' Header line and a compact, truncated expression
#' @keywords internal
#' @noRd
format_gee <- function(x, width = getOption("width", 80), max_lines = 3) {
  header <- sprintf("<gee %s>", gee_type(x))
  expr <- deparse_gee(x, depth = 0)
  lines <- strwrap(expr, width = width - 2, exdent = 2)
  if (length(lines) > max_lines) {
    lines <- c(lines[seq_len(max_lines)], "  ...")
  }
  c(header, lines)
}

#' Readable one-line representation of an expression
#' @keywords internal
#' @noRd
deparse_gee <- function(x, depth = 0) {
  if (depth > 6) return("...")
  if (is_gee(x)) {
    node <- x@node
    return(switch(node$kind,
      invocation = {
        fn <- if (is.character(node$fn)) node$fn else deparse_gee(node$fn, depth + 1)
        args <- node$args[!vapply(node$args, is.null, logical(1))]
        inner <- vapply(names(args), function(n) {
          paste0(n, " = ", deparse_gee(args[[n]], depth + 1))
        }, character(1))
        paste0(fn, "(", paste(inner, collapse = ", "), ")")
      },
      constant = deparse_gee(node$value, depth + 1),
      variable = node$name %||% "<arg>",
      "function" = paste0(
        "function(", paste(node$arg_names, collapse = ", "), ") ",
        deparse_gee(node$body, depth + 1)
      ),
      "?"
    ))
  }
  if (is.null(x)) return("null")
  if (inherits(x, c("Date", "POSIXt"))) x <- format(x)
  if (is.function(x)) return("<function>")
  if (is.list(x) || (is.atomic(x) && length(x) != 1)) {
    items <- if (is.list(x)) x else as.list(x)
    shown <- utils::head(items, 5)
    parts <- vapply(shown, deparse_gee, character(1), depth = depth + 1)
    if (!is.null(names(x)) && length(x) > 0) {
      parts <- paste0(names(shown), ": ", parts)
      open <- "{"
      close <- "}"
    } else {
      open <- "["
      close <- "]"
    }
    if (length(items) > 5) parts <- c(parts, "...")
    return(paste0(open, paste(parts, collapse = ", "), close))
  }
  if (is.character(x)) return(encodeString(x, quote = "\""))
  if (is.logical(x)) return(if (is.na(x)) "null" else tolower(as.character(x)))
  format(x)
}
