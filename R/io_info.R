# -----------------------------------------------------------------------------
# Computing values (getInfo)
# -----------------------------------------------------------------------------

#' Compute an Earth Engine object and return its value
#'
#' Evaluates the expression on the Earth Engine servers and returns the
#' result as an R value: numbers, strings, lists, and nested lists for
#' dictionaries and objects such as image or collection metadata. Equivalent
#' to `getInfo()` in the JavaScript and Python clients (also available as
#' `x$getInfo()`).
#'
#' Results are limited in size by Earth Engine (computations time out after
#' a few minutes and responses cannot be larger than a few MB). Use
#' [gee_as_terra()] for pixels and [gee_as_sf()] for features.
#'
#' @param x An Earth Engine object.
#' @param simplify Logical. Simplify JSON arrays to R vectors (and matrices
#'   where possible)? If `FALSE`, arrays are returned as lists.
#'
#' @returns An R value. Lists (dictionaries, arrays of objects and the
#'   metadata of images, collections and features) have class `gee_info`:
#'   they behave as normal lists, but print as a tree (see [print.gee_info()]).
#'   Use [gee_view_info()] to browse them interactively and `unclass()` to
#'   get the plain list.
#' @family download
#' @export
#' @examplesIf gee_is_initialized()
#' gee_number(1)$add(2) |> gee_get_info()
#' gee_image("USGS/SRTMGL1_003") |> gee_image_band_names() |> gee_get_info()
#'
#' # Metadata prints as a tree
#' info <- gee_image("USGS/SRTMGL1_003") |> gee_get_info()
#' info
#' info$bands[[1]]$crs
gee_get_info <- function(x, simplify = TRUE) {
  assert_flag(simplify)
  resp <- gee_request("value:compute", body = list(expression = gee_encode(x))) |>
    httr2::req_perform()
  text <- httr2::resp_body_string(resp)
  out <- jsonlite::fromJSON(
    text,
    simplifyVector = simplify,
    simplifyDataFrame = FALSE,
    simplifyMatrix = simplify
  )
  new_gee_info(out$result)
}
