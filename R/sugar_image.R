# -----------------------------------------------------------------------------
# Client-side helpers for images
# -----------------------------------------------------------------------------

#' Select bands of an image
#'
#' @param x An `Image`.
#' @param ... Band selectors: names, regular expressions or 0-based indices,
#'   either as separate arguments (`"B4", "B3"`) or as one vector or list
#'   (`c("B4", "B3")`). As in the JavaScript and Python clients, two vectors
#'   are interpreted as selectors and new names.
#' @param new_names Optional new names for the selected bands.
#'
#' @returns A lazy `Image`.
#' @family image helpers
#' @export
#' @examples
#' img <- gee_image("COPERNICUS/S2_SR_HARMONIZED/20240601T105031_20240601T105744_T30TVK")
#' gee_image_select(img, "B4", "B3", "B2")
#' gee_image_select(img, c("B4", "B3", "B2"), c("red", "green", "blue"))
gee_image_select <- function(x, ..., new_names = NULL) {
  rlang::check_required(x)
  args <- list(...)
  selectors <- list()
  if (length(args) > 0) {
    first <- args[[1]]
    is_scalar <- (is.character(first) || is.numeric(first)) && length(first) == 1
    if (length(args) > 2 || is_scalar) {
      selectors <- args
    } else {
      selectors <- first
      if (length(args) == 2) new_names <- args[[2]]
    }
  }
  gee_invoke("Image.select", input = x, bandSelectors = selectors, newNames = new_names)
}

#' Rename the bands of an image
#'
#' @param x An `Image`.
#' @param ... New names, as separate arguments or as one vector or list.
#'
#' @returns A lazy `Image`.
#' @family image helpers
#' @export
#' @examples
#' gee_image("USGS/SRTMGL1_003") |>
#'   gee_image_rename("dem")
gee_image_rename <- function(x, ...) {
  rlang::check_required(x)
  args <- list(...)
  names <- if (length(args) == 1 && (length(args[[1]]) != 1 || is.list(args[[1]]) || is_gee(args[[1]]))) {
    args[[1]]
  } else {
    args
  }
  gee_invoke("Image.rename", input = x, names = names)
}

#' Clip an image to a geometry
#'
#' Masks the pixels of an image outside a geometry. The output image keeps the
#' bands and metadata of the input. As in the Python client, `geometry` is
#' converted with [gee_geometry()], so sf objects and bounding boxes can be
#' used directly. To clip to a `FeatureCollection`, use
#' [gee_image_clip_to_collection()].
#'
#' @param x An `Image`.
#' @param geometry A `Geometry` or `Feature`, or any value accepted by
#'   [gee_geometry()]: an sf/sfc/sfg object, an `sf::st_bbox()`, a
#'   `terra::SpatExtent`, a bounding box `c(xmin, ymin, xmax, ymax)` in
#'   degrees, or a GeoJSON geometry.
#'
#' @returns A lazy `Image`.
#' @family image helpers
#' @export
#' @examples
#' dem <- gee_image("USGS/SRTMGL1_003")
#' gee_image_clip(dem, c(-3.9, 40.3, -3.5, 40.6))
#' gee_image_clip(dem, gee_geometry_point(c(-3.7, 40.4))$buffer(1000))
gee_image_clip <- function(x, geometry) {
  rlang::check_required(x)
  rlang::check_required(geometry)
  if (!is_gee(geometry)) {
    geometry <- gee_geometry(geometry)
  }
  gee_invoke("Image.clip", input = x, geometry = geometry)
}

#' Evaluate an arithmetic expression on images
#'
#' Computes a new image from an expression in the Earth Engine expression
#' language, as `expression()` does in the JavaScript and Python clients. The
#' bands of `x` are available with `b()`, as `b(0)` or `b("B8")`. Other
#' variables in the expression are images supplied in `map`; their bands can
#' be accessed as `NAME.band_name` or `NAME[0]`.
#'
#' @param x An `Image`.
#' @param expression The expression, a string, e.g.
#'   `"(NIR - RED) / (NIR + RED)"` or `"b('B8') * 0.0001"`.
#' @param map Optional named list of the variables used in `expression`.
#'   Each value is converted with [gee_image()], so numbers become constant
#'   images.
#'
#' @returns A lazy `Image`.
#' @family image helpers
#' @export
#' @examples
#' img <- gee_image("COPERNICUS/S2_SR_HARMONIZED/20240601T105031_20240601T105744_T30TVK")
#' gee_image_expression(
#'   img,
#'   "(NIR - RED) / (NIR + RED)",
#'   map = list(NIR = img$select("B8"), RED = img$select("B4"))
#' )
#' img$expression("b('B8') * 0.0001")
gee_image_expression <- function(x, expression, map = NULL) {
  assert_gee(x, "Image")
  assert_string(expression)
  if (length(map) > 0) {
    nms <- names(map)
    if (!is.list(map) || is.null(nms) || any(!nzchar(nms)) || anyDuplicated(nms)) {
      cli::cli_abort("{.arg map} must be a list with unique names.", call = NULL)
    }
  }
  # Port of Python `Image.expression`: `Image.parseExpression` returns an
  # algorithm taking the default image plus one image per variable, which is
  # then applied to them.
  arg_name <- "DEFAULT_EXPRESSION_IMAGE"
  args <- c(stats::setNames(list(x), arg_name), lapply(map, gee_image))
  body <- gee_invoke(
    "Image.parseExpression",
    expression = expression, argName = arg_name, vars = as.list(names(args))
  )
  gee_new("Image", node_invocation(body, args))
}
