# -----------------------------------------------------------------------------
# Results of gee_get_info(): tree printing and interactive viewer
# -----------------------------------------------------------------------------

#' Mark a computed list as Earth Engine info (prints as a tree)
#' @keywords internal
#' @noRd
new_gee_info <- function(x) {
  if (!is.list(x) || is.data.frame(x)) return(x)
  structure(x, class = c("gee_info", "list"))
}

#' @export
`[.gee_info` <- function(x, i, ...) {
  new_gee_info(NextMethod())
}

#' @export
`[[.gee_info` <- function(x, i, ...) {
  new_gee_info(NextMethod())
}

#' @export
`$.gee_info` <- function(x, name) {
  new_gee_info(.subset2(x, name, exact = FALSE))
}

#' Print the result of `gee_get_info()` as a tree
#'
#' Lists returned by [gee_get_info()] (image, collection, feature metadata,
#' dictionaries, ...) are printed as a tree, similar to `geemap` and the
#' Earth Engine Code Editor console. Long lists and deep levels are truncated;
#' use [gee_view_info()] to browse the whole object interactively, or
#' `unclass()` to get the plain list.
#'
#' @param x A `gee_info` object, as returned by [gee_get_info()].
#' @param max_depth Maximum number of levels shown. Deeper elements are
#'   summarised in one line. Defaults to the `gee4r.info_max_depth` option
#'   (4).
#' @param max_items Maximum number of children shown for each element.
#'   Defaults to the `gee4r.info_max_items` option (10).
#' @param width Maximum width of the lines.
#' @param ... Ignored.
#'
#' @returns `print()` returns `x` invisibly; `format()` returns a character
#'   vector with the lines of the tree.
#' @name gee_info
#' @keywords internal
#' @export
#' @examples
#' info <- structure(
#'   list(
#'     type = "Image",
#'     id = "USGS/SRTMGL1_003",
#'     bands = list(list(
#'       id = "elevation",
#'       data_type = list(type = "PixelType", precision = "int", min = -32768, max = 32767),
#'       crs = "EPSG:4326"
#'     ))
#'   ),
#'   class = c("gee_info", "list")
#' )
#' info
#' print(info, max_depth = 1)
print.gee_info <- function(x, max_depth = NULL, max_items = NULL,
                           width = getOption("width", 80), ...) {
  cat(format(x, max_depth = max_depth, max_items = max_items, width = width), sep = "\n")
  invisible(x)
}

#' @rdname gee_info
#' @export
format.gee_info <- function(x, max_depth = NULL, max_items = NULL,
                            width = getOption("width", 80), ...) {
  max_depth <- max_depth %||% gee_option("info_max_depth", 4)
  max_items <- max_items %||% gee_option("info_max_items", 10)
  assert_number(max_depth, positive = TRUE)
  assert_number(max_items, positive = TRUE)
  assert_number(width, positive = TRUE)

  # Nodes are accumulated in an environment, then rendered with cli::tree().
  acc <- new.env(parent = emptyenv())
  acc$id <- character()
  acc$children <- list()
  acc$label <- character()
  add_node <- function(label) {
    id <- as.character(length(acc$id) + 1L)
    acc$id <- c(acc$id, id)
    acc$children <- c(acc$children, list(character()))
    acc$label <- c(acc$label, label)
    id
  }
  add_child <- function(parent, child) {
    i <- match(parent, acc$id)
    acc$children[[i]] <- c(acc$children[[i]], child)
  }
  label_width <- max(width - 10, 20)

  walk <- function(value, prefix, depth) {
    expand <- is.list(value) && length(value) > 0 && depth < max_depth &&
      !is_inline_info(value)
    label <- paste0(prefix, if (is.list(value)) {
      info_summary(value)
    } else {
      info_value(value, label_width - nchar(prefix))
    })
    id <- add_node(truncate_label(label, label_width))
    if (!expand) return(id)

    keys <- names(value)
    n <- length(value)
    shown <- seq_len(min(n, max_items))
    for (i in shown) {
      key <- if (is.null(keys) || !nzchar(keys[i])) paste0("[", i, "]") else keys[i]
      add_child(id, walk(value[[i]], paste0(key, ": "), depth + 1))
    }
    if (n > max_items) {
      more <- paste0(cli::symbol$ellipsis, " ", n - max_items, " more")
      add_child(id, add_node(cli::col_grey(more)))
    }
    id
  }
  walk(unclass(x), "", 0)

  data <- data.frame(id = acc$id, stringsAsFactors = FALSE)
  data$children <- acc$children
  data$label <- acc$label
  as.character(cli::tree(data, root = "1"))
}

#' View the result of `gee_get_info()` interactively
#'
#' Opens Earth Engine metadata as a collapsible tree in the RStudio or
#' Positron Viewer (or the browser), as `geemap` does in Jupyter. Useful for
#' large objects such as image collections, whose printed tree is truncated.
#' Requires the \pkg{listviewer} package.
#'
#' @param x An Earth Engine object (computed with
#'   `gee_get_info(x, simplify = FALSE)`), or the result of [gee_get_info()].
#' @param mode Viewer mode: `"view"` (read-only tree), `"tree"` (editable
#'   tree) or `"code"` (JSON text).
#' @param ... Passed to [listviewer::jsonedit()].
#'
#' @returns An htmlwidget.
#' @family download
#' @export
#' @examplesIf gee_is_initialized() && requireNamespace("listviewer", quietly = TRUE)
#' gee_image("USGS/SRTMGL1_003") |> gee_view_info()
#'
#' info <- gee_image_collection("COPERNICUS/S2_SR_HARMONIZED")$limit(3) |>
#'   gee_get_info()
#' gee_view_info(info)
gee_view_info <- function(x, mode = c("view", "tree", "code"), ...) {
  mode <- rlang::arg_match(mode)
  rlang::check_installed("listviewer", "to view Earth Engine metadata interactively.")
  if (is_gee(x)) {
    x <- gee_get_info(x, simplify = FALSE)
  }
  if (!is.list(x)) {
    cli::cli_abort(
      "{.arg x} must be an Earth Engine object or a list, not {.obj_type_friendly {x}}.",
      call = NULL
    )
  }
  listviewer::jsonedit(unclass(x), mode = mode, ...)
}

# -----------------------------------------------------------------------------
# Labels
# -----------------------------------------------------------------------------

#' One-line summary of a list (Earth Engine objects get a specific one)
#' @keywords internal
#' @noRd
info_summary <- function(x) {
  type <- if (is.character(x[["type"]]) && length(x[["type"]]) == 1) x[["type"]] else NULL
  id <- if (is.character(x[["id"]]) && length(x[["id"]]) == 1) x[["id"]] else NULL
  n_props <- length(x[["properties"]])

  if (identical(type, "PixelType")) return(pixel_type_summary(x))
  if (!is.null(id) && !is.null(x[["data_type"]])) return(band_summary(x))

  if (!is.null(type) && type %in% c("Image", "ImageCollection", "FeatureCollection", "Feature")) {
    detail <- switch(type,
      Image = plural(length(x[["bands"]]), "band"),
      ImageCollection = plural(length(x[["features"]]), "element"),
      FeatureCollection = plural(length(x[["features"]]), "element"),
      Feature = paste0(
        c(if (is.list(x[["geometry"]])) x[["geometry"]]$type, plural(n_props, "property", "properties")),
        collapse = ", "
      )
    )
    return(paste0(type, if (!is.null(id)) paste0(" ", id), " (", detail, ")"))
  }
  if (!is.null(type) && !is.null(x[["coordinates"]])) {
    n <- length(unlist(x[["coordinates"]])) %/% 2
    return(paste0(type, " (", plural(n, "vertex", "vertices"), ")"))
  }
  if (is.null(names(x))) {
    paste0("List (", plural(length(x), "element"), ")")
  } else {
    paste0("Object (", plural(length(x), "property", "properties"), ")")
  }
}

#' Lists that are summarised in one line instead of expanded
#' @keywords internal
#' @noRd
is_inline_info <- function(x) {
  identical(x[["type"]], "PixelType")
}

#' `int in [0, 255]`
#' @keywords internal
#' @noRd
pixel_type_summary <- function(x) {
  out <- x[["precision"]] %||% "PixelType"
  if (!is.null(x[["min"]]) && !is.null(x[["max"]])) {
    member <- if (cli::is_utf8_output()) "\u2208" else "in"
    range <- paste0("[", format_number(x[["min"]]), ", ", format_number(x[["max"]]), "]")
    out <- paste(out, member, range)
  }
  out
}

#' `"B4", unsigned int16, EPSG:32630, 10980x10980 px`
#' @keywords internal
#' @noRd
band_summary <- function(x) {
  parts <- c(
    encodeString(x[["id"]], quote = "\""),
    if (is.list(x[["data_type"]])) pixel_type_summary(x[["data_type"]]),
    if (is.character(x[["crs"]])) x[["crs"]],
    if (length(x[["dimensions"]]) == 2) paste0(paste(unlist(x[["dimensions"]]), collapse = "x"), " px")
  )
  paste(parts, collapse = ", ")
}

#' Format a leaf value
#' @keywords internal
#' @noRd
info_value <- function(x, width = 60) {
  if (is.null(x)) return("null")
  if (is.list(x)) return(info_summary(x))
  if (is.matrix(x)) {
    return(sprintf("Matrix (%d x %d)", nrow(x), ncol(x)))
  }
  items <- if (is.character(x)) {
    encodeString(x, quote = "\"")
  } else if (is.logical(x)) {
    ifelse(is.na(x), "null", tolower(as.character(x)))
  } else if (is.numeric(x)) {
    vapply(x, format_number, character(1))
  } else {
    format(x)
  }
  if (length(items) == 1) return(items)
  out <- paste0("[", paste(items, collapse = ", "), "]")
  if (nchar(out) > width) {
    out <- paste0("List (", plural(length(x), "element"), "): ", out)
  }
  out
}

#' Numbers: integers in full (e.g. timestamps), others with 7 digits
#' @keywords internal
#' @noRd
format_number <- function(x) {
  if (is.na(x)) return("null")
  if (is.finite(x) && x == round(x) && abs(x) <= 2^53) {
    return(format(x, scientific = FALSE, trim = TRUE))
  }
  format(x, digits = 7, trim = TRUE)
}

#' @keywords internal
#' @noRd
plural <- function(n, singular, plural = paste0(singular, "s")) {
  paste(n, if (n == 1) singular else plural)
}

#' @keywords internal
#' @noRd
truncate_label <- function(x, width) {
  if (cli::ansi_nchar(x) <= width) return(x)
  cli::ansi_strtrim(x, width, ellipsis = cli::symbol$ellipsis)
}
