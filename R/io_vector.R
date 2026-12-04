# -----------------------------------------------------------------------------
# Vector downloads (table:computeFeatures -> sf / duckspatial)
# -----------------------------------------------------------------------------

#' Download features as an sf object
#'
#' Computes a `FeatureCollection` (or a `Feature` or `Geometry`) on the
#' Earth Engine servers and downloads its features, page by page, as an sf
#' object in longitude/latitude (EPSG:4326).
#'
#' Downloads go through the interactive API, which suits up to a few hundred
#' thousand simple features; very large tables should be exported instead.
#'
#' @param x An Earth Engine `FeatureCollection`, `Feature` or `Geometry`.
#' @param max_features Maximum number of features to download (`Inf` for
#'   all).
#' @param page_size Number of features per request (at most 1000).
#' @param quiet Logical. Suppress messages?
#'
#' @returns An sf object.
#' @family download
#' @export
#' @examplesIf gee_is_initialized()
#' spain <- gee_feature_collection("USDOS/LSIB_SIMPLE/2017") |>
#'   gee_collection_filter(gee_filter_eq("country_na", "Spain")) |>
#'   gee_as_sf()
gee_as_sf <- function(x, max_features = Inf, page_size = 1000, quiet = NULL) {
  rlang::check_installed("sf", reason = "to download features.")
  path <- download_features(x, max_features, page_size, quiet = gee_quiet(quiet))
  if (is.null(path)) {
    return(sf::st_sf(geometry = sf::st_sfc(crs = 4326)))
  }
  sf::read_sf(path)
}

#' Download features as a duckspatial lazy table
#'
#' Like [gee_as_sf()], but opens the downloaded features with
#' [duckspatial::ddbs_open_dataset()] and returns a lazy `duckspatial_df`,
#' ready for fast spatial operations on large data.
#'
#' @inheritParams gee_as_sf
#'
#' @returns A lazy `duckspatial_df` in longitude/latitude (EPSG:4326).
#' @family download
#' @export
#' @examplesIf gee_is_initialized() && rlang::is_installed("duckspatial")
#' countries <- gee_feature_collection("USDOS/LSIB_SIMPLE/2017") |>
#'   gee_as_duckspatial()
gee_as_duckspatial <- function(x, max_features = Inf, page_size = 1000, quiet = NULL) {
  rlang::check_installed("duckspatial", reason = "to open features with DuckDB.")
  path <- download_features(x, max_features, page_size, quiet = gee_quiet(quiet))
  if (is.null(path)) {
    return(duckspatial::as_duckspatial_df(sf::st_sf(geometry = sf::st_sfc(crs = 4326))))
  }
  duckspatial::ddbs_open_dataset(path, crs = 4326)
}

#' Download the features of a collection to a GeoJSON file
#'
#' @returns The path of the file, or `NULL` when there are no features.
#' @keywords internal
#' @noRd
download_features <- function(x, max_features = Inf, page_size = 1000, quiet = FALSE,
                              call = rlang::caller_env()) {
  features <- fetch_features(x, max_features, page_size, quiet = quiet, call = call)
  if (length(features) == 0) return(NULL)

  dir <- file.path(tempdir(), "gee4r")
  dir.create(dir, showWarnings = FALSE, recursive = TRUE)
  path <- tempfile("features_", tmpdir = dir, fileext = ".geojson")
  writeLines(to_json(list(type = "FeatureCollection", features = features)), path, useBytes = TRUE)
  path
}

#' Compute the features of a collection, page by page
#'
#' @returns A list of GeoJSON features (parsed JSON).
#' @keywords internal
#' @noRd
fetch_features <- function(x, max_features = Inf, page_size = 1000, quiet = FALSE,
                           call = rlang::caller_env()) {
  assert_number(max_features, positive = TRUE, call = call)
  assert_number(page_size, positive = TRUE, call = call)
  page_size <- as.integer(min(page_size, 1000))
  x <- as_feature_collection(x, call = call)
  if (is.finite(max_features)) {
    x <- gee_collection_limit(x, limit = as.integer(max_features))
  }
  expression <- gee_encode(x)

  pages <- list()
  token <- NULL
  n <- 0
  repeat {
    body <- list(expression = expression, pageSize = page_size)
    body$pageToken <- token
    page <- gee_request("table:computeFeatures", body = body, call = call) |>
      gee_perform_json()
    pages[[length(pages) + 1]] <- page$features
    n <- n + length(page$features)
    if (!quiet && !is.null(page$nextPageToken)) {
      cli::cli_inform(c(">" = "Downloaded {n} features..."), .frequency = "always")
    }
    token <- page$nextPageToken
    if (is.null(token) || !nzchar(token)) break
  }
  do.call(c, pages)
}

#' @keywords internal
#' @noRd
as_feature_collection <- function(x, call = rlang::caller_env()) {
  if (gee_is(x, "FeatureCollection")) return(x)
  if (gee_is(x, c("Feature", "Geometry"))) return(gee_feature_collection(x))
  if (gee_is(x, "ImageCollection")) {
    cli::cli_abort(
      "{.arg x} is an {.cls ImageCollection}. Use {.fn gee_as_terra} for pixels or {.fn gee_get_info} for metadata.",
      call = call
    )
  }
  if (is_gee(x)) return(gee_cast(x, "FeatureCollection"))
  cli::cli_abort("{.arg x} must be an Earth Engine feature collection, not {.obj_type_friendly {x}}.", call = call)
}
