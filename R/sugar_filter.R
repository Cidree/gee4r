# -----------------------------------------------------------------------------
# Client-side helpers to build filters (as `ee.Filter.*` in the JS/Python API)
# -----------------------------------------------------------------------------

#' Build filters on properties
#'
#' Shortcuts to compare a property with a value: `gee_filter_eq()` (equal),
#' `gee_filter_neq()` (not equal), `gee_filter_lt()` (less than),
#' `gee_filter_lte()` (less than or equal), `gee_filter_gt()` (greater than),
#' `gee_filter_gte()` (greater than or equal), and `gee_filter_in_list()`
#' (value in a list). Use them with [gee_collection_filter()].
#'
#' @param name Property name.
#' @param value Value to compare with (for `gee_filter_in_list()`, a vector
#'   or list of values).
#'
#' @returns A lazy Earth Engine `Filter`.
#' @name gee_filters
#' @family filters
#' @examples
#' gee_feature_collection("USDOS/LSIB_SIMPLE/2017") |>
#'   gee_collection_filter(gee_filter_eq("country_na", "Spain"))
NULL

#' @rdname gee_filters
#' @export
gee_filter_eq <- function(name, value) {
  gee_invoke("Filter.equals", leftField = name, rightValue = value)
}

#' @rdname gee_filters
#' @export
gee_filter_neq <- function(name, value) {
  gee_filter_not(gee_filter_eq(name, value))
}

#' @rdname gee_filters
#' @export
gee_filter_lt <- function(name, value) {
  gee_invoke("Filter.lessThan", leftField = name, rightValue = value)
}

#' @rdname gee_filters
#' @export
gee_filter_lte <- function(name, value) {
  gee_filter_not(gee_filter_gt(name, value))
}

#' @rdname gee_filters
#' @export
gee_filter_gt <- function(name, value) {
  gee_invoke("Filter.greaterThan", leftField = name, rightValue = value)
}

#' @rdname gee_filters
#' @export
gee_filter_gte <- function(name, value) {
  gee_filter_not(gee_filter_lt(name, value))
}

#' @rdname gee_filters
#' @export
gee_filter_in_list <- function(name, value) {
  gee_invoke("Filter.listContains", leftValue = gee_list(value), rightField = name)
}

#' Filter by date
#'
#' Keeps elements whose `system:time_start` is in `[start, end)`.
#'
#' @inheritParams gee_collection_filter_date
#' @returns A lazy Earth Engine `Filter`.
#' @family filters
#' @export
#' @examples
#' gee_filter_date("2024-01-01", "2025-01-01")
gee_filter_date <- function(start, end = NULL) {
  date_range <- gee_invoke("DateRange", start = start, end = end)
  gee_invoke("Filter.dateRangeContains", leftValue = date_range, rightField = "system:time_start")
}

#' Filter by location
#'
#' Keeps elements whose footprint intersects a geometry.
#'
#' @inheritParams gee_collection_filter_bounds
#' @param max_error Optional error margin, in meters.
#' @returns A lazy Earth Engine `Filter`.
#' @family filters
#' @export
#' @examples
#' gee_filter_bounds(c(-4, 40, -3, 41))
gee_filter_bounds <- function(geometry, max_error = NULL) {
  feature <- gee_invoke("Feature", geometry = geometry)
  gee_invoke("Filter.intersects", leftField = ".all", rightValue = feature, maxError = max_error)
}

#' Combine filters
#'
#' `gee_filter_and()` keeps elements that pass all filters, `gee_filter_or()`
#' those that pass any of them.
#'
#' @param ... Filters, as separate arguments or as one list.
#' @returns A lazy Earth Engine `Filter`.
#' @family filters
#' @export
#' @examples
#' gee_filter_and(gee_filter_gt("cloud", 0), gee_filter_lt("cloud", 20))
gee_filter_and <- function(...) {
  gee_invoke("Filter.and", filters = dots_as_list(...))
}

#' @rdname gee_filter_and
#' @export
gee_filter_or <- function(...) {
  gee_invoke("Filter.or", filters = dots_as_list(...))
}

#' Collect `...` as a list, or take a single list argument as is
#' @keywords internal
#' @noRd
dots_as_list <- function(...) {
  dots <- list(...)
  if (length(dots) == 1 && (is.list(dots[[1]]) || gee_is(dots[[1]], "List"))) {
    return(dots[[1]])
  }
  dots
}
