# -----------------------------------------------------------------------------
# Extraction (Image.reduceRegions -> sf / data frame)
# -----------------------------------------------------------------------------

#' Extract image values for points and polygons
#'
#' Summarizes the pixels of an image (or of every image of a collection)
#' inside each feature of `y`, with `Image.reduceRegions` on the Earth Engine
#' servers, and downloads the results as an sf object or a data frame. It
#' covers zonal statistics (the mean of each band in each polygon) and time
#' series at points or polygons.
#'
#' Local features are sent to Earth Engine in batches of `batch_size`, without
#' their attributes, and the results are joined back to `y`, so the output
#' keeps the attributes, geometry and CRS of `y`. For an Earth Engine
#' collection, the features are downloaded with their properties and
#' geometry (in longitude/latitude).
#'
#' Features with no valid pixels (for example, outside the image or fully
#' masked) get `NA`.
#'
#' @param x An Earth Engine `Image` or `ImageCollection`.
#' @param y Features to extract values for: an sf object (or `sfc`, terra
#'   `SpatVector` or `duckspatial_df`), or an Earth Engine
#'   `FeatureCollection`, `Feature` or `Geometry`.
#' @param fun Reducer: the name of an Earth Engine reducer without arguments
#'   (`"mean"`, `"median"`, `"min"`, `"max"`, `"sum"`, `"count"`, `"first"`,
#'   `"mode"`, `"stdDev"`, ...) or a `Reducer` object, such as
#'   `gee$Reducer$percentile(c(10, 90))`. Several statistics at once: a
#'   character vector of names (`c("min", "mean", "max")`) or a list mixing
#'   names and `Reducer` objects; they are combined into one reducer
#'   (`Reducer.combine`), so all are computed in the same pass.
#' @param scale Pixel size in meters at which to reduce. When `NULL`, the
#'   nominal scale of the first band (of the first image of a collection) is
#'   used. Composites made on the server (e.g. with
#'   [gee_image_collection_median()]) have no native scale, so set it for them.
#' @param crs Optional projection to reduce in, such as `"EPSG:3035"`.
#' @param tile_scale Optional number between 0.1 and 16 that reduces the
#'   memory used per tile; increase it if the computation runs out of memory.
#' @param batch_size Number of local features sent per request.
#' @param geometry Logical. Return an sf object (`TRUE`) or a data frame
#'   without geometries (`FALSE`)?
#' @param quiet Logical. Suppress messages?
#'
#' @returns An sf object (or a data frame when `geometry = FALSE`) with the
#'   columns of `y` and the reducer outputs, named as Earth Engine names them:
#'   the band names for a single-output reducer (such as `"mean"`) on a
#'   multiband image, the output names (such as `mean`, or `p10` and `p90`)
#'   on a single-band image, and names such as `B4_p10` otherwise. Features
#'   outside the image or fully masked get `NA`. For an `ImageCollection`,
#'   there is one row per
#'   feature and image, with the columns `image_id` (the image's
#'   `system:index`) and `date` (its `system:time_start`, as a `POSIXct` in
#'   UTC).
#' @family download
#' @export
#' @examplesIf gee_is_initialized() && rlang::is_installed("sf")
#' pts <- sf::st_as_sf(
#'   data.frame(site = c("a", "b"), lon = c(-3.70, -3.60), lat = c(40.42, 40.45)),
#'   coords = c("lon", "lat"), crs = 4326
#' )
#'
#' # Elevation at points
#' gee_image("USGS/SRTMGL1_003") |>
#'   gee_extract(pts)
#'
#' # Several statistics in 1 km buffers
#' gee_image("USGS/SRTMGL1_003") |>
#'   gee_extract(sf::st_buffer(pts, 1000), fun = c("min", "mean", "max"))
#'
#' # NDVI time series at points
#' gee_image_collection("MODIS/061/MOD13Q1") |>
#'   gee_collection_filter_date("2024-01-01", "2024-04-01") |>
#'   gee_image_collection_select("NDVI") |>
#'   gee_extract(pts, fun = "first", scale = 250)
gee_extract <- function(x, y, fun = "mean", scale = NULL, crs = NULL, tile_scale = NULL,
                        batch_size = 500, geometry = TRUE, quiet = NULL) {
  rlang::check_installed("sf", reason = "to extract values.")
  assert_gee(x, c("Image", "ImageCollection"))
  rlang::check_required(y)
  assert_number(scale, null_ok = TRUE, positive = TRUE)
  assert_string(crs, null_ok = TRUE)
  assert_number(tile_scale, null_ok = TRUE, positive = TRUE)
  assert_number(batch_size, positive = TRUE)
  assert_flag(geometry)
  quiet <- gee_quiet(quiet)
  reducer <- extract_reducer(fun)
  is_collection <- gee_is(x, "ImageCollection")
  y <- extract_local_features(y)
  scale <- extract_scale(x, scale, quiet = quiet)

  if (is_gee(y)) {
    fc <- as_feature_collection(y)
    expr <- extract_expression(x, fc, reducer, scale, crs, tile_scale, drop_geometry = !geometry)
    out <- extract_download(expr, geometry = geometry)
    return(extract_tidy(out, is_collection, geometry = geometry))
  }

  extract_local(x, y, reducer, scale, crs, tile_scale, batch_size, geometry, quiet, is_collection)
}

#' Reducer from names and Reducer objects, combined into one
#' @keywords internal
#' @noRd
extract_reducer <- function(fun, call = rlang::caller_env()) {
  if (gee_is(fun, "Reducer")) return(fun)
  if (!(is.character(fun) || is.list(fun)) || length(fun) == 0) {
    cli::cli_abort(
      "{.arg fun} must be reducer names or Earth Engine {.cls Reducer}s, not {.obj_type_friendly {fun}}.",
      call = call
    )
  }
  fun <- as.list(fun)
  names_ <- unlist(Filter(is.character, fun))
  dup <- unique(names_[duplicated(names_)])
  if (length(dup) > 0) {
    cli::cli_abort("{.arg fun} has duplicated reducers: {.val {dup}}.", call = call)
  }
  reducers <- lapply(fun, extract_reducer_one, call = call)
  Reduce(function(a, b) gee_reducer_combine(a, b, shared_inputs = TRUE), reducers)
}

#' One reducer from a name or a Reducer object
#' @keywords internal
#' @noRd
extract_reducer_one <- function(fun, call = rlang::caller_env()) {
  if (gee_is(fun, "Reducer")) return(fun)
  if (!is.character(fun) || length(fun) != 1 || is.na(fun) || !nzchar(fun)) {
    cli::cli_abort(
      "Each element of {.arg fun} must be a reducer name or an Earth Engine {.cls Reducer}, not {.obj_type_friendly {fun}}.",
      call = call
    )
  }
  name <- paste0("Reducer.", fun)
  alg <- .gee_api$algorithms[[name]]
  if (is.null(alg)) {
    known <- sub("^Reducer\\.", "", grep("^Reducer\\.", names(.gee_api$algorithms), value = TRUE))
    close <- known[utils::adist(tolower(fun), tolower(known)) <= 2]
    cli::cli_abort(
      c(
        "{.val {fun}} is not an Earth Engine reducer.",
        "i" = if (length(close) > 0) "Did you mean {.or {.val {close}}}?"
      ),
      call = call
    )
  }
  required <- vapply(alg$args, function(a) !isTRUE(a$optional), logical(1))
  if (any(required)) {
    args <- vapply(alg$args[required], function(a) a$name, character(1))
    cli::cli_abort(
      c(
        "Reducer {.val {fun}} needs arguments ({.arg {args}}).",
        "i" = "Pass a {.cls Reducer} instead, e.g. {.code gee$Reducer${fun}(...)}."
      ),
      call = call
    )
  }
  gee_call(name)
}

#' Local features as an sf object, or an Earth Engine object unchanged
#' @keywords internal
#' @noRd
extract_local_features <- function(y, call = rlang::caller_env()) {
  if (is_gee(y)) {
    if (!gee_is(y, c("FeatureCollection", "Feature", "Geometry"))) {
      cli::cli_abort(
        "{.arg y} must be an Earth Engine {.cls FeatureCollection}, {.cls Feature} or {.cls Geometry}, not {.cls {gee_type(y)}}.",
        call = call
      )
    }
    return(y)
  }
  if (inherits(y, "duckspatial_df")) {
    rlang::check_installed("duckspatial")
    y <- duckspatial::ddbs_collect(y, as = "sf")
  }
  if (inherits(y, "SpatVector")) y <- sf::st_as_sf(y)
  if (inherits(y, "sfg")) y <- sf::st_sfc(y, crs = 4326)
  if (inherits(y, "sfc")) y <- sf::st_sf(geometry = y)
  if (!inherits(y, "sf")) {
    cli::cli_abort(
      "{.arg y} must be an sf object or an Earth Engine feature collection, not {.obj_type_friendly {y}}.",
      call = call
    )
  }
  if (is.na(sf::st_crs(y))) {
    cli::cli_abort("{.arg y} has no CRS; set one with {.fn sf::st_set_crs}.", call = call)
  }
  y
}

#' Scale to reduce at: the given one or the nominal scale of the first band
#' @keywords internal
#' @noRd
extract_scale <- function(x, scale, quiet = FALSE, call = rlang::caller_env()) {
  if (!is.null(scale)) return(scale)
  img <- if (gee_is(x, "ImageCollection")) gee_collection_first(x) else x
  nominal <- img |>
    gee_image_select(0) |>
    gee_image_projection() |>
    gee_projection_nominal_scale() |>
    gee_get_info()
  if (!is.numeric(nominal) || length(nominal) != 1 || nominal >= 1e5) {
    cli::cli_abort(
      c(
        "{.arg x} has no usable native scale (nominal scale {signif(nominal, 6)} m).",
        "i" = "Images computed on the server, such as composites, default to a 1 degree projection.",
        "i" = "Set {.arg scale} (in meters)."
      ),
      call = call
    )
  }
  if (!quiet) cli::cli_inform(c("i" = "Using {.arg scale} = {signif(nominal, 6)} m."))
  nominal
}

#' Server-side extraction: reduceRegions on an image or on every image
#' @keywords internal
#' @noRd
extract_expression <- function(x, fc, reducer, scale, crs, tile_scale, drop_geometry) {
  finish <- function(f) {
    if (drop_geometry) gee_feature_select(f, list(".*"), retain_geometry = FALSE) else f
  }
  reduce <- function(img) {
    gee_image_reduce_regions(img, fc, reducer, scale = scale, crs = crs, tile_scale = tile_scale)
  }
  if (!gee_is(x, "ImageCollection")) {
    out <- reduce(x)
    if (drop_geometry) out <- gee_collection_map(out, finish)
    return(out)
  }
  per_image <- gee_collection_map(x, function(img) {
    id <- gee_element_get(img, "system:index")
    date <- gee_element_get(img, "system:time_start")
    gee_collection_map(reduce(img), function(f) {
      f |>
        gee_element_set("image_id", id) |>
        gee_element_set("date", date) |>
        gee_cast("Feature") |>
        finish()
    })
  })
  gee_cast(gee_collection_flatten(per_image), "FeatureCollection")
}

#' Download a feature collection as sf (or a data frame)
#' @keywords internal
#' @noRd
extract_download <- function(expr, geometry = TRUE, call = rlang::caller_env()) {
  if (geometry) {
    path <- download_features(expr, quiet = TRUE, call = call)
    if (is.null(path)) return(NULL)
    return(sf::st_read(path, quiet = TRUE))
  }
  features <- fetch_features(expr, quiet = TRUE, call = call)
  if (length(features) == 0) return(NULL)
  properties_to_df(lapply(features, function(f) f$properties %||% list()))
}

#' Data frame from a list of feature properties (missing ones become NA)
#' @keywords internal
#' @noRd
properties_to_df <- function(props) {
  cols <- unique(unlist(lapply(props, names)))
  out <- lapply(cols, function(col) {
    values <- lapply(props, function(p) p[[col]])
    scalar <- vapply(values, function(v) is.null(v) || (is.atomic(v) && length(v) == 1), logical(1))
    if (all(scalar)) {
      unlist(lapply(values, function(v) if (is.null(v)) NA else v))
    } else {
      I(values)
    }
  })
  names(out) <- cols
  as.data.frame(out, check.names = FALSE, stringsAsFactors = FALSE)
}

#' Batches of local features, joined back to `y`
#' @keywords internal
#' @noRd
extract_local <- function(x, y, reducer, scale, crs, tile_scale, batch_size, geometry,
                          quiet, is_collection, call = rlang::caller_env()) {
  n <- nrow(y)
  ids <- seq_len(n)
  starts <- seq(1, max(n, 1), by = batch_size)
  results <- list()
  for (i in seq_along(starts)) {
    rows <- ids[ids >= starts[i] & ids < starts[i] + batch_size]
    if (length(rows) == 0) next
    if (!quiet && length(starts) > 1) {
      cli::cli_inform(c(">" = "Extracting batch {i}/{length(starts)}..."), .frequency = "always")
    }
    chunk <- sf::st_sf(gee4r_row = rows, geometry = sf::st_geometry(y)[rows])
    fc <- gee_feature_collection(chunk)
    expr <- extract_expression(x, fc, reducer, scale, crs, tile_scale, drop_geometry = TRUE)
    res <- extract_download(expr, geometry = FALSE, call = call)
    if (!is.null(res)) results[[length(results) + 1]] <- as.data.frame(res)
  }

  values <- extract_bind(results)
  if (is.null(values) || nrow(values) == 0) {
    values <- data.frame(gee4r_row = integer())
  }
  values <- extract_tidy(values, is_collection, geometry = FALSE)
  values$gee4r_row <- as.integer(values$gee4r_row)
  if (is_collection) {
    values <- values[order(values$gee4r_row, values$date), , drop = FALSE]
  } else {
    # Features without results (e.g. outside the image) keep a row with NAs.
    missing <- setdiff(ids, values$gee4r_row)
    if (length(missing) > 0) {
      values <- extract_bind(list(values, data.frame(gee4r_row = missing)))
    }
    values <- values[order(values$gee4r_row), , drop = FALSE]
  }

  value_cols <- setdiff(names(values), "gee4r_row")
  clash <- intersect(value_cols, setdiff(names(y), attr(y, "sf_column")))
  if (length(clash) > 0) {
    cli::cli_warn(
      "Column{?s} {.field {clash}} of {.arg y} {?is/are} replaced by the extracted values.",
      call = call
    )
  }
  out <- y[values$gee4r_row, setdiff(names(y), clash)]
  for (col in value_cols) out[[col]] <- values[[col]]
  if (is_collection) {
    first <- c("image_id", "date")
    attrs <- setdiff(names(out), c(first, attr(out, "sf_column")))
    keep <- setdiff(attrs, value_cols)
    out <- out[, c(keep, first, setdiff(value_cols, first))]
  }
  rownames(out) <- NULL
  if (!geometry) out <- sf::st_drop_geometry(out)
  out
}

#' rbind data frames whose columns differ
#' @keywords internal
#' @noRd
extract_bind <- function(dfs) {
  dfs <- Filter(Negate(is.null), dfs)
  if (length(dfs) == 0) return(NULL)
  cols <- unique(unlist(lapply(dfs, names)))
  dfs <- lapply(dfs, function(d) {
    for (col in setdiff(cols, names(d))) d[[col]] <- rep(NA, nrow(d))
    d[cols]
  })
  do.call(rbind, dfs)
}

#' Collection columns: image_id first and date as POSIXct
#' @keywords internal
#' @noRd
extract_tidy <- function(out, is_collection, geometry = TRUE) {
  if (is.null(out)) {
    out <- data.frame()
    if (geometry) out <- sf::st_sf(geometry = sf::st_sfc(crs = 4326))
  }
  if (!is_collection) return(out)
  n <- nrow(out)
  if (!"image_id" %in% names(out)) out$image_id <- rep(NA_character_, n)
  if (!"date" %in% names(out)) out$date <- rep(NA_real_, n)
  out$image_id <- as.character(out$image_id)
  out$date <- as.POSIXct(as.numeric(out$date) / 1000, origin = "1970-01-01", tz = "UTC")
  out
}
