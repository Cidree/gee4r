# -----------------------------------------------------------------------------
# Client-side helpers for collections (not part of the algorithm list)
# -----------------------------------------------------------------------------

#' Element type of a collection (`Image`, `Feature` or `Element`)
#' @keywords internal
#' @noRd
element_type <- function(x) {
  if (gee_is(x, "ImageCollection")) return("Image")
  if (gee_is(x, "FeatureCollection")) return("Feature")
  "Element"
}

#' Filter a collection by date
#'
#' Keeps the elements whose `system:time_start` property is in
#' `[start, end)`. Equivalent to `filterDate()` in the JavaScript and Python
#' clients.
#'
#' @param x An `ImageCollection` or `FeatureCollection`.
#' @param start Start date (inclusive): a string such as `"2024-06-01"`, a
#'   `Date`, a `POSIXct`, milliseconds since the epoch, or an Earth Engine
#'   `Date`.
#' @param end Optional end date (exclusive). If missing, a 1-millisecond
#'   range starting at `start` is used.
#'
#' @returns A lazy collection of the same type as `x`.
#' @family collection helpers
#' @export
#' @examples
#' gee_image_collection("COPERNICUS/S2_SR_HARMONIZED") |>
#'   gee_collection_filter_date("2024-06-01", "2024-07-01")
gee_collection_filter_date <- function(x, start, end = NULL) {
  assert_gee(x, "Collection")
  gee_collection_filter(x, gee_filter_date(start, end))
}

#' Filter a collection by location
#'
#' Keeps the elements whose footprint intersects `geometry`. Equivalent to
#' `filterBounds()` in the JavaScript and Python clients.
#'
#' @param x An `ImageCollection` or `FeatureCollection`.
#' @param geometry A geometry: an Earth Engine `Geometry`, `Feature` or
#'   `FeatureCollection`, or any spatial object accepted by [gee_geometry()]
#'   (sf, bbox, `SpatExtent`, ...).
#'
#' @returns A lazy collection of the same type as `x`.
#' @family collection helpers
#' @export
#' @examples
#' gee_image_collection("COPERNICUS/S2_SR_HARMONIZED") |>
#'   gee_collection_filter_bounds(gee_geometry_point(c(-3.7, 40.4)))
gee_collection_filter_bounds <- function(x, geometry) {
  assert_gee(x, "Collection")
  gee_collection_filter(x, gee_filter_bounds(geometry))
}

#' Apply a function to each element of a collection
#'
#' The function is written in R but runs on the Earth Engine servers: it is
#' called once, with a placeholder element, to record the operations it
#' applies. It must therefore only use Earth Engine operations on its
#' argument (no `gee_get_info()`, no R control flow depending on server
#' values).
#'
#' @param x An `ImageCollection` or `FeatureCollection`.
#' @param fn A function of one argument (an `Image` for image collections, a
#'   `Feature` for feature collections) returning an Earth Engine object.
#' @param drop_nulls Logical. Drop the elements for which `fn` returns null?
#'
#' @returns A lazy collection of the same type as `x`.
#' @family collection helpers
#' @export
#' @examples
#' gee_image_collection("COPERNICUS/S2_SR_HARMONIZED") |>
#'   gee_collection_map(\(img) img$normalizedDifference(c("B8", "B4")))
gee_collection_map <- function(x, fn, drop_nulls = NULL) {
  assert_gee(x, "Collection")
  assert_function(fn)
  assert_flag(drop_nulls, null_ok = TRUE)
  type <- element_type(x)
  with_cast <- function(e) fn(gee_cast(e, type))
  algorithm <- gee_function(with_cast)
  out <- gee_invoke("Collection.map", collection = x, baseAlgorithm = algorithm, dropNulls = drop_nulls)
  gee_cast(out, gee_type(x))
}

#' Iterate a function over a collection
#'
#' Applies `fn(element, previous)` to each element of the collection, where
#' `previous` is the value returned by the previous call (or `first` on the
#' first call), and returns the last value.
#'
#' @param x An `ImageCollection` or `FeatureCollection`.
#' @param fn A function of two arguments (the current element and the
#'   previous result).
#' @param first Initial value.
#'
#' @returns A lazy Earth Engine object (cast it, e.g. with [gee_number()] or
#'   [gee_list()], to use its methods).
#' @family collection helpers
#' @export
#' @examples
#' gee_image_collection("COPERNICUS/S2_SR_HARMONIZED") |>
#'   gee_collection_limit(3) |>
#'   gee_collection_iterate(\(img, prev) gee_list(prev)$add(img$date()), list())
gee_collection_iterate <- function(x, fn, first) {
  assert_gee(x, "Collection")
  assert_function(fn)
  type <- element_type(x)
  with_cast <- function(e, prev) fn(gee_cast(e, type), prev)
  algorithm <- gee_function(with_cast)
  gee_invoke("Collection.iterate", collection = x, `function` = algorithm, first = first)
}

#' First element of a collection
#'
#' @param x An `ImageCollection` or `FeatureCollection`.
#'
#' @returns A lazy `Image` (for image collections), `Feature` (for feature
#'   collections) or `Element`.
#' @family collection helpers
#' @export
#' @examples
#' gee_image_collection("COPERNICUS/S2_SR_HARMONIZED") |>
#'   gee_collection_first()
gee_collection_first <- function(x) {
  assert_gee(x, "Collection")
  gee_cast(gee_invoke("Collection.first", collection = x), element_type(x))
}

#' Select bands of the images of a collection
#'
#' @param x An `ImageCollection`.
#' @param ... Band selectors (names, regular expressions or 0-based indices),
#'   given as separate arguments or as one vector.
#' @param new_names Optional new band names.
#'
#' @returns A lazy `ImageCollection`.
#' @family collection helpers
#' @export
#' @examples
#' gee_image_collection("COPERNICUS/S2_SR_HARMONIZED") |>
#'   gee_image_collection_select("B4", "B3", "B2")
gee_image_collection_select <- function(x, ..., new_names = NULL) {
  assert_gee(x, "ImageCollection")
  selectors <- list(...)
  gee_collection_map(x, function(img) {
    do.call(gee_image_select, c(list(img), selectors, list(new_names = new_names)))
  })
}

#' Sort a collection by a property
#'
#' Equivalent to `sort()` in the JavaScript and Python clients.
#'
#' @param x An `ImageCollection` or `FeatureCollection`.
#' @param property Name of the property to sort by.
#' @param ascending Logical. Sort in ascending order? Defaults to `TRUE` on
#'   the server.
#'
#' @returns A lazy collection of the same type as `x`.
#' @family collection helpers
#' @export
#' @examples
#' gee_image_collection("COPERNICUS/S2_SR_HARMONIZED") |>
#'   gee_collection_sort("CLOUDY_PIXEL_PERCENTAGE")
gee_collection_sort <- function(x, property, ascending = NULL) {
  assert_gee(x, "Collection")
  assert_string(property)
  assert_flag(ascending, null_ok = TRUE)
  out <- gee_invoke("Collection.limit", collection = x, key = property, ascending = ascending)
  gee_cast(out, gee_type(x))
}

#' Select properties of the features of a collection
#'
#' Keeps (and optionally renames) the properties of each feature, as
#' `select()` does on feature collections in the JavaScript and Python
#' clients.
#'
#' @param x A `FeatureCollection`.
#' @param ... Property selectors (names or regular expressions), either as
#'   separate arguments (`"a", "b"`) or as one vector (`c("a", "b")`). As in
#'   the JavaScript and Python clients, two vectors are interpreted as
#'   selectors and new names.
#' @param new_properties Optional new names for the selected properties.
#' @param retain_geometry Logical. Keep the geometries? With `FALSE`, the
#'   features have no geometry.
#'
#' @returns A lazy `FeatureCollection`.
#' @family collection helpers
#' @export
#' @examples
#' countries <- gee_feature_collection("USDOS/LSIB_SIMPLE/2017")
#' gee_feature_collection_select(countries, "country_na", "wld_rgn")
#' gee_feature_collection_select(countries, "country_na", new_properties = "name")
gee_feature_collection_select <- function(x, ..., new_properties = NULL, retain_geometry = TRUE) {
  assert_gee(x, "FeatureCollection")
  assert_flag(retain_geometry)
  args <- unname(list(...))
  if (length(args) == 0) {
    cli::cli_abort("At least one property selector is required.", call = NULL)
  }
  first <- args[[1]]
  is_scalar <- is.character(first) && length(first) == 1
  if (length(args) > 2 || is_scalar) {
    selectors <- args
  } else {
    selectors <- first
    if (length(args) == 2) new_properties <- args[[2]]
  }
  gee_collection_map(x, function(f) {
    gee_invoke(
      "Feature.select",
      input = f, propertySelectors = selectors, newProperties = new_properties,
      retainGeometry = retain_geometry
    )
  })
}
