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
