# -----------------------------------------------------------------------------
# Export tasks (image:export, table:export) and task tracking (operations)
# -----------------------------------------------------------------------------
#
# Port of `ee/batch.py` (`Export.image.*`, `Export.table.*`,
# `_prepare_image_export_config()`, `_prepare_table_export_config()`) and of
# `Image.prepare_for_export()` in `ee/image.py`. The request bodies must stay
# identical to the Python client's (checked against golden fixtures).

#' Export an image to Google Drive, Cloud Storage or an Earth Engine asset
#'
#' Starts a batch task that computes an image on the Earth Engine servers and
#' writes it to Google Drive, a Cloud Storage bucket or an Earth Engine
#' asset, as `Export.image.toDrive()`, `toCloudStorage()` and `toAsset()` do
#' in the JavaScript and Python clients. Use exports for outputs too large
#' for [gee_as_terra()]. The task starts right away; follow it with
#' [gee_task_status()] or wait for it with [gee_task_wait()].
#'
#' The region, scale and projection are applied to the image as the Python
#' client does: `crs` and `crs_transform` reproject it
#' (`Image.reproject()`, or `Image.setDefaultProjection()` when only `crs` is
#' given), and `region`, `scale` and `dimensions` clip and resample it
#' (`Image.clipToBoundsAndScale()`, or `Image.clip()` when only `region` is
#' given).
#'
#' For an `ImageCollection`, one task is started per image. The id of the image
#' (its `system:index`) is added to the description and to the file name
#' prefix (`<prefix>_<image id>`). In `gee_export_image_to_asset()`,
#' `asset_id` is the image collection to write to, which must exist (see
#' [gee_asset_create_collection()]), and each image is saved as
#' `<asset_id>/<image id>`.
#'
#' @param x An `Image` or `ImageCollection`.
#' @param description Task name, shown in the task list.
#' @param folder Name of a Drive folder to write to (created if it does not
#'   exist). Defaults to the root of your Drive.
#' @param bucket Name of the Cloud Storage bucket to write to.
#' @param prefix File name prefix (Drive file name or Cloud Storage object
#'   name). Defaults to `description`.
#' @param asset_id Id of the destination asset: `"projects/<project>/assets/<path>"`,
#'   a legacy `"users/<user>/<path>"` id, or a path in the assets of the current
#'   project (`gee_session()`), e.g. `"exports/dem"`.
#' @param region Area to export: a `Geometry`, or any value accepted by
#'   [gee_geometry()] (sf/sfc object, `sf::st_bbox()`, `terra::SpatExtent`,
#'   `c(xmin, ymin, xmax, ymax)` in degrees, GeoJSON). Defaults to the
#'   footprint of the image.
#' @param scale Resolution in meters per pixel. Defaults to the native
#'   resolution of the image.
#' @param crs CRS of the output, e.g. `"EPSG:32630"`. Defaults to the CRS of
#'   the image.
#' @param crs_transform Affine transform of the output: 6 numbers
#'   `c(x_scale, x_shearing, x_translation, y_shearing, y_scale, y_translation)`.
#'   Requires `crs`.
#' @param dimensions Output size in pixels: one number (maximum dimension),
#'   `c(width, height)`, or a string `"WIDTHxHEIGHT"`.
#' @param max_pixels Maximum number of pixels to export. The task fails if
#'   the export covers more. The server default is 1e8.
#' @param file_format `"GeoTIFF"` (default) or `"TFRecord"`. The Earth Engine
#'   names `"GEO_TIFF"` and `"TF_RECORD_IMAGE"` work too.
#' @param cloud_optimized Logical. Write Cloud Optimized GeoTIFFs?
#' @param no_data Optional value written to masked pixels of GeoTIFFs.
#' @param file_dimensions Size in pixels of each output file when the image is
#'   split into several files: one number (square) or `c(width, height)`.
#'   Must be a multiple of `shard_size`.
#' @param skip_empty_tiles Logical. Skip writing fully masked GeoTIFF tiles?
#' @param shard_size Size in pixels of the tiles the image is computed in
#'   (256 by default).
#' @param pyramiding_policy How pyramid levels of an asset are computed:
#'   one of `"mean"` (default), `"sample"`, `"min"`, `"max"` or `"mode"`,
#'   or a named character vector by band, with `.default` for the other bands,
#'   e.g. `c(.default = "mean", landcover = "mode")`.
#' @param overwrite Logical. Overwrite the asset if it exists?
#' @param priority Optional task priority within the project, an integer
#'   between 0 and 9999 (default 100).
#'
#' @returns A `gee_task` object (see [gee_task_status()]), or a list of them
#'   named by image id for an `ImageCollection`.
#' @family export
#' @name gee_export_image
#' @examplesIf gee_is_initialized()
#' dem <- gee_image("USGS/SRTMGL1_003")
#' task <- gee_export_image_to_drive(
#'   dem,
#'   description = "dem_madrid",
#'   folder = "gee4r",
#'   region = c(-4, 40, -3.5, 40.5),
#'   scale = 90
#' )
#' task
#' gee_task_wait(task)
#'
#' # One task per image of a collection
#' region <- c(-3.72, 40.40, -3.68, 40.43)
#' tasks <- gee_image_collection("COPERNICUS/S2_SR_HARMONIZED") |>
#'   gee_collection_filter_bounds(region) |>
#'   gee_collection_filter_date("2024-07-01", "2024-07-10") |>
#'   gee_image_collection_select(c("B4", "B8")) |>
#'   gee_export_image_to_drive("s2", folder = "gee4r", region = region, scale = 10)
#' lapply(tasks, gee_task_wait)
NULL

#' @rdname gee_export_image
#' @export
gee_export_image_to_drive <- function(x, description = "myExportImageTask", folder = NULL, prefix = NULL,
                                      region = NULL, scale = NULL, crs = NULL, crs_transform = NULL,
                                      dimensions = NULL, max_pixels = NULL, file_format = "GeoTIFF",
                                      cloud_optimized = FALSE, no_data = NULL, file_dimensions = NULL,
                                      skip_empty_tiles = FALSE, shard_size = NULL, priority = NULL) {
  assert_string(folder, null_ok = TRUE)
  assert_string(prefix, null_ok = TRUE)
  export_image(
    x, description, "drive",
    destination = list(folder = folder, prefix = prefix),
    region = region, scale = scale, crs = crs, crs_transform = crs_transform,
    dimensions = dimensions, max_pixels = max_pixels, file_format = file_format,
    cloud_optimized = cloud_optimized, no_data = no_data, file_dimensions = file_dimensions,
    skip_empty_tiles = skip_empty_tiles, shard_size = shard_size, priority = priority
  )
}

#' @rdname gee_export_image
#' @export
gee_export_image_to_gcs <- function(x, bucket, description = "myExportImageTask", prefix = NULL,
                                    region = NULL, scale = NULL, crs = NULL, crs_transform = NULL,
                                    dimensions = NULL, max_pixels = NULL, file_format = "GeoTIFF",
                                    cloud_optimized = FALSE, no_data = NULL, file_dimensions = NULL,
                                    skip_empty_tiles = FALSE, shard_size = NULL, priority = NULL) {
  rlang::check_required(bucket)
  assert_string(bucket)
  assert_string(prefix, null_ok = TRUE)
  export_image(
    x, description, "gcs",
    destination = list(bucket = bucket, prefix = prefix),
    region = region, scale = scale, crs = crs, crs_transform = crs_transform,
    dimensions = dimensions, max_pixels = max_pixels, file_format = file_format,
    cloud_optimized = cloud_optimized, no_data = no_data, file_dimensions = file_dimensions,
    skip_empty_tiles = skip_empty_tiles, shard_size = shard_size, priority = priority
  )
}

#' @rdname gee_export_image
#' @export
gee_export_image_to_asset <- function(x, asset_id, description = "myExportImageTask",
                                      pyramiding_policy = NULL, overwrite = FALSE,
                                      region = NULL, scale = NULL, crs = NULL, crs_transform = NULL,
                                      dimensions = NULL, max_pixels = NULL, shard_size = NULL,
                                      priority = NULL) {
  rlang::check_required(asset_id)
  export_image(
    x, description, "asset",
    destination = list(
      asset_id = asset_id, overwrite = overwrite, pyramiding_policy = pyramiding_policy
    ),
    region = region, scale = scale, crs = crs, crs_transform = crs_transform,
    dimensions = dimensions, max_pixels = max_pixels, shard_size = shard_size,
    priority = priority
  )
}

#' Export a table to Google Drive, Cloud Storage or an Earth Engine asset
#'
#' Starts a batch task that computes a feature collection on the Earth Engine
#' servers and writes it to Google Drive, a Cloud Storage bucket or an Earth
#' Engine table asset, as `Export.table.toDrive()`, `toCloudStorage()` and
#' `toAsset()` do in the JavaScript and Python clients. Use exports for tables
#' too large for [gee_as_sf()]. The task starts right away; follow it with
#' [gee_task_status()] or wait for it with [gee_task_wait()].
#'
#' @param x A `FeatureCollection`, or a `Feature`, `Geometry` or any value
#'   accepted by [gee_feature_collection()].
#' @inheritParams gee_export_image
#' @param file_format `"CSV"` (default), `"GeoJSON"`, `"KML"`, `"KMZ"`,
#'   `"SHP"` or `"TFRecord"`.
#' @param selectors Optional character vector of the properties to write.
#'   All properties by default.
#' @param max_vertices Optional maximum number of vertices per geometry.
#'   Geometries with more vertices are cut into pieces.
#'
#' @returns A `gee_task` object (see [gee_task_status()]).
#' @family export
#' @name gee_export_table
#' @examplesIf gee_is_initialized()
#' countries <- gee_feature_collection("USDOS/LSIB_SIMPLE/2017") |>
#'   gee_collection_filter(gee_filter_eq("wld_rgn", "Europe"))
#' task <- gee_export_table_to_drive(
#'   countries,
#'   description = "europe",
#'   file_format = "GeoJSON",
#'   selectors = c("country_na", "country_co")
#' )
#' gee_task_wait(task)
NULL

#' @rdname gee_export_table
#' @export
gee_export_table_to_drive <- function(x, description = "myExportTableTask", folder = NULL, prefix = NULL,
                                      file_format = "CSV", selectors = NULL, max_vertices = NULL,
                                      priority = NULL) {
  assert_string(folder, null_ok = TRUE)
  assert_string(prefix, null_ok = TRUE)
  request <- export_table_request(
    x, description, "drive",
    destination = list(folder = folder, prefix = prefix),
    file_format = file_format, selectors = selectors, max_vertices = max_vertices,
    priority = priority
  )
  start_export("table:export", request, list(type = "drive", prefix = prefix %||% description))
}

#' @rdname gee_export_table
#' @export
gee_export_table_to_gcs <- function(x, bucket, description = "myExportTableTask", prefix = NULL,
                                    file_format = "CSV", selectors = NULL, max_vertices = NULL,
                                    priority = NULL) {
  rlang::check_required(bucket)
  assert_string(bucket)
  assert_string(prefix, null_ok = TRUE)
  request <- export_table_request(
    x, description, "gcs",
    destination = list(bucket = bucket, prefix = prefix),
    file_format = file_format, selectors = selectors, max_vertices = max_vertices,
    priority = priority
  )
  start_export("table:export", request, list(type = "gcs", bucket = bucket, prefix = prefix %||% description))
}

#' @rdname gee_export_table
#' @export
gee_export_table_to_asset <- function(x, asset_id, description = "myExportTableTask",
                                      overwrite = FALSE, max_vertices = NULL, priority = NULL) {
  rlang::check_required(asset_id)
  request <- export_table_request(
    x, description, "asset",
    destination = list(asset_id = asset_id, overwrite = overwrite),
    max_vertices = max_vertices, priority = priority
  )
  start_export("table:export", request, list(type = "asset"))
}

# -- Request bodies ------------------------------------------------------------

#' Export an image, or every image of a collection (one task per image)
#'
#' All the requests are built before starting the first task, so invalid
#' arguments do not leave a collection half exported.
#' @param ... Arguments of `export_image_request()`.
#' @keywords internal
#' @noRd
export_image <- function(x, description, to, destination, ..., call = rlang::caller_env()) {
  rlang::check_required(x, call = call)
  start <- function(request, destination) {
    info <- list(type = to)
    if (to != "asset") {
      info$bucket <- destination$bucket
      info$prefix <- destination$prefix %||% request$description
    }
    start_export("image:export", request, info, call = call)
  }
  if (!gee_is(x, "ImageCollection")) {
    return(start(export_image_request(x, description, to, destination, ..., call = call), destination))
  }

  assert_string(description, call = call)
  if (to == "asset") assert_string(destination$asset_id, arg = "asset_id", call = call)
  ids <- gee_collection_aggregate_array(x, "system:index") |>
    gee_get_info() |>
    unlist() |>
    check_image_ids(call = call)
  destinations <- lapply(ids, function(id) {
    if (to == "asset") {
      destination$asset_id <- paste0(sub("/$", "", destination$asset_id), "/", id)
    } else {
      destination$prefix <- paste0(destination$prefix %||% description, "_", id)
    }
    destination
  })
  requests <- Map(function(id, dest) {
    export_image_request(
      collection_image(x, id), paste0(description, "_", id), to, dest, ..., call = call
    )
  }, ids, destinations)
  tasks <- Map(start, requests, destinations)
  invisible(stats::setNames(tasks, ids))
}

#' Build an `ExportImageRequest` (without `requestId`)
#'
#' Port of `_prepare_image_export_config()` in `ee/batch.py`.
#' @keywords internal
#' @noRd
export_image_request <- function(x, description, to, destination, region = NULL, scale = NULL,
                                 crs = NULL, crs_transform = NULL, dimensions = NULL,
                                 max_pixels = NULL, file_format = "GeoTIFF", cloud_optimized = FALSE,
                                 no_data = NULL, file_dimensions = NULL, skip_empty_tiles = FALSE,
                                 shard_size = NULL, priority = NULL, call = rlang::caller_env()) {
  assert_gee(x, "Image", call = call)
  assert_string(description, call = call)
  assert_number(scale, null_ok = TRUE, positive = TRUE, call = call)
  assert_string(crs, null_ok = TRUE, call = call)
  assert_number(max_pixels, null_ok = TRUE, positive = TRUE, call = call)
  assert_string(file_format, call = call)
  assert_flag(cloud_optimized, call = call)
  assert_number(no_data, null_ok = TRUE, call = call)
  assert_flag(skip_empty_tiles, call = call)
  assert_count(shard_size, null_ok = TRUE, call = call)
  assert_priority(priority, call = call)

  image <- prepare_image_for_export(
    x,
    region = region, scale = scale, crs = crs, crs_transform = crs_transform,
    dimensions = dimensions, call = call
  )
  request <- list(expression = image, description = description)

  if (to == "asset") {
    pyramiding <- pyramiding_options(destination$pyramiding_policy, call = call)
    options <- list(earthEngineDestination = earth_engine_destination(destination, call = call))
    if (!is.null(shard_size)) options$tileSize <- list(value = as.integer(shard_size))
    options <- c(options, pyramiding)
    request$assetExportOptions <- options
  } else {
    format <- image_file_format(file_format)
    options <- list(fileFormat = format)
    options <- c(options, file_destination(to, destination, description))
    if (format == "GEO_TIFF") {
      tiff <- list()
      if (cloud_optimized) tiff$cloudOptimized <- TRUE
      if (!is.null(no_data)) tiff$noData <- list(floatValue = no_data)
      if (!is.null(file_dimensions)) {
        d <- parse_dimensions(file_dimensions, arg = "file_dimensions", call = call)
        if (length(d) == 1) d <- c(d, d)
        tiff$tileDimensions <- list(width = d[[1]], height = d[[2]])
      }
      if (skip_empty_tiles) tiff$skipEmptyFiles <- TRUE
      if (!is.null(shard_size)) tiff$tileSize <- list(value = as.integer(shard_size))
      if (length(tiff) > 0) options$geoTiffOptions <- tiff
    } else if (cloud_optimized || !is.null(no_data) || !is.null(file_dimensions) || skip_empty_tiles) {
      cli::cli_abort(
        "{.arg cloud_optimized}, {.arg no_data}, {.arg file_dimensions} and {.arg skip_empty_tiles} only apply to GeoTIFF exports.",
        call = call
      )
    }
    request$fileExportOptions <- options
  }
  if (!is.null(max_pixels)) request$maxPixels <- list(value = int64_string(max_pixels))
  if (!is.null(priority)) request$priority <- list(value = as.integer(priority))
  request
}

#' Build an `ExportTableRequest` (without `requestId`)
#'
#' Port of `_prepare_table_export_config()` in `ee/batch.py`.
#' @keywords internal
#' @noRd
export_table_request <- function(x, description, to, destination, file_format = "CSV",
                                 selectors = NULL, max_vertices = NULL, priority = NULL,
                                 call = rlang::caller_env()) {
  rlang::check_required(x, call = call)
  if (is_gee(x) && !any(gee_class_chain(x) %in% c("FeatureCollection", "Feature", "Geometry"))) {
    cli::cli_abort(
      "{.arg x} must be an Earth Engine {.cls FeatureCollection}, {.cls Feature} or {.cls Geometry}, not {.cls {gee_type(x)}}.",
      call = call
    )
  }
  collection <- gee_feature_collection(x)
  assert_string(description, call = call)
  assert_string(file_format, call = call)
  assert_character(selectors, null_ok = TRUE, call = call)
  assert_count(max_vertices, null_ok = TRUE, call = call)
  assert_priority(priority, call = call)

  request <- list(expression = collection, description = description)
  if (to == "asset") {
    request$assetExportOptions <- list(
      earthEngineDestination = earth_engine_destination(destination, call = call)
    )
  } else {
    request$fileExportOptions <- c(
      list(fileFormat = table_file_format(file_format)),
      file_destination(to, destination, description)
    )
  }
  if (!is.null(selectors)) {
    if (length(selectors) == 1) selectors <- strsplit(selectors, ",", fixed = TRUE)[[1]]
    request$selectors <- as.list(selectors)
  }
  if (!is.null(max_vertices)) request$maxVertices <- list(value = as.integer(max_vertices))
  if (!is.null(priority)) request$priority <- list(value = as.integer(priority))
  request
}

#' Apply region, scale and projection to an image before exporting it
#'
#' Port of `Image.prepare_for_export()` (`_apply_crs_and_affine()` and
#' `_apply_selection_and_scale()` in `ee/image.py`).
#' @keywords internal
#' @noRd
prepare_image_for_export <- function(x, region = NULL, scale = NULL, crs = NULL, crs_transform = NULL,
                                     dimensions = NULL, call = rlang::caller_env()) {
  dims <- if (!is.null(dimensions)) parse_dimensions(dimensions, call = call)
  dimensions_consumed <- FALSE

  # Projection: reproject to crs + crs_transform, or set a default projection.
  if (!is.null(crs_transform) && is.null(crs)) {
    cli::cli_abort("{.arg crs} is required when {.arg crs_transform} is given.", call = call)
  }
  if (!is.null(crs)) {
    if (!is.null(crs_transform)) {
      crs_transform <- parse_crs_transform(crs_transform, call = call)
      x <- gee_invoke("Image.reproject", image = x, crs = crs, crsTransform = crs_transform)
      # crs + crs_transform + width and height (no region nor scale): export
      # exactly that rectangle of pixels in that projection.
      if (length(dims) == 2 && is.null(region) && is.null(scale)) {
        region <- gee_invoke_list("GeometryConstructors.Rectangle", list(
          coordinates = list(0, 0, dims[[1]], dims[[2]]),
          crs = gee_invoke("Image.projection", image = x),
          geodesic = FALSE,
          evenOdd = TRUE
        ))
        dims <- NULL
        dimensions_consumed <- TRUE
      }
    } else {
      x <- gee_invoke(
        "Image.setDefaultProjection",
        image = x, crs = crs, crsTransform = list(1, 0, 0, 0, -1, 0)
      )
    }
  }

  # Region and scale: clip, or clip and resample.
  args <- list()
  if (!is.null(region)) {
    args$geometry <- gee_geometry(region)
  }
  if (length(dims) == 1) args$maxDimension <- dims[[1]]
  if (length(dims) == 2) {
    args$width <- dims[[1]]
    args$height <- dims[[2]]
  }
  if (!is.null(scale)) args$scale <- scale
  if (length(args) == 0) return(x)
  if (dimensions_consumed || any(c("maxDimension", "width", "height", "scale") %in% names(args))) {
    return(gee_invoke_list("Image.clipToBoundsAndScale", c(list(input = x), args)))
  }
  gee_invoke("Image.clip", input = x, geometry = args$geometry)
}

#' Drive or Cloud Storage destination (`driveDestination`, `cloudStorageDestination`)
#' @keywords internal
#' @noRd
file_destination <- function(to, destination, description) {
  prefix <- destination$prefix %||% description
  if (to == "drive") {
    d <- list()
    d$folder <- destination$folder
    d$filenamePrefix <- prefix
    return(list(driveDestination = d))
  }
  list(cloudStorageDestination = list(bucket = destination$bucket, filenamePrefix = prefix))
}

#' Asset destination (`earthEngineDestination`)
#' @keywords internal
#' @noRd
earth_engine_destination <- function(destination, call = rlang::caller_env()) {
  assert_string(destination$asset_id, arg = "asset_id", call = call)
  assert_flag(destination$overwrite, arg = "overwrite", call = call)
  list(name = asset_name(destination$asset_id), overwrite = destination$overwrite)
}

#' Asset id -> asset name (`projects/*/assets/**`)
#'
#' As `convert_asset_id_to_asset_name()` in the Python client, except that
#' ids without a `users/` or `projects/` prefix are placed in the assets of
#' the current project.
#' @keywords internal
#' @noRd
asset_name <- function(id) {
  pattern <- "^projects/((?:\\w+(?:[\\w\\-]+\\.[\\w\\-]+)*?\\.\\w+\\:)?[a-z][a-z0-9\\-]{4,28}[a-z0-9])/assets/"
  # Root folder of a project's assets.
  if (grepl("^projects/[^/]+/assets/?$", id)) return(sub("/$", "", id))
  if (grepl(paste0(pattern, ".*$"), id, perl = TRUE)) return(id)
  if (sub("/.*$", "", id) %in% c("users", "projects")) {
    return(paste0("projects/earthengine-legacy/assets/", id))
  }
  paste0("projects/", gee_project(), "/assets/", sub("^/+", "", id))
}

#' Pyramiding policy of an image asset export
#' @keywords internal
#' @noRd
pyramiding_options <- function(policy, call = rlang::caller_env()) {
  if (is.null(policy)) return(list())
  if (is.list(policy)) policy <- unlist(policy)
  valid <- c("MEAN", "SAMPLE", "MIN", "MAX", "MODE")
  if (!is.character(policy) || length(policy) == 0 || anyNA(policy) ||
    !all(toupper(policy) %in% valid)) {
    cli::cli_abort(
      "{.arg pyramiding_policy} must contain {.or {.val {tolower(valid)}}}.",
      call = call
    )
  }
  nms <- names(policy)
  if (is.null(nms)) {
    if (length(policy) != 1) {
      cli::cli_abort("A {.arg pyramiding_policy} for several bands must be named by band.", call = call)
    }
    nms <- ".default"
  }
  if (any(!nzchar(nms))) {
    cli::cli_abort("All elements of {.arg pyramiding_policy} must be named.", call = call)
  }
  policy <- stats::setNames(toupper(policy), nms)
  out <- list()
  if (".default" %in% nms) out$pyramidingPolicy <- policy[[".default"]]
  bands <- policy[nms != ".default"]
  if (length(bands) > 0) out$pyramidingPolicyOverrides <- as.list(bands)
  out
}

#' Legacy image file format names -> `ImageFileFormat`
#' @keywords internal
#' @noRd
image_file_format <- function(x) {
  x <- toupper(x)
  switch(x,
    JPG = "JPEG",
    AUTO = "AUTO_JPEG_PNG",
    GEOTIFF = "GEO_TIFF",
    TFRECORD = "TF_RECORD_IMAGE",
    NUMPY = "NPY",
    x
  )
}

#' Legacy table file format names -> `TableFileFormat`
#' @keywords internal
#' @noRd
table_file_format <- function(x) {
  x <- toupper(x)
  switch(x,
    GEOJSON = "GEO_JSON",
    TFRECORD = "TF_RECORD_TABLE",
    x
  )
}

#' Parse `dimensions`: a number, `c(width, height)` or `"WIDTHxHEIGHT"`
#' @keywords internal
#' @noRd
parse_dimensions <- function(x, arg = "dimensions", call = rlang::caller_env()) {
  if (is.character(x) && length(x) == 1) {
    x <- suppressWarnings(as.numeric(strsplit(x, "x", fixed = TRUE)[[1]]))
  }
  if (!is.numeric(x) || !length(x) %in% 1:2 || anyNA(x) || any(x <= 0) || any(x != round(x))) {
    cli::cli_abort(
      "{.arg {arg}} must be one positive integer, {.code c(width, height)} or {.val WIDTHxHEIGHT}.",
      call = call
    )
  }
  as.list(as.integer(x))
}

#' Parse `crs_transform`: 6 numbers, or a string `"[a, b, c, d, e, f]"`
#' @keywords internal
#' @noRd
parse_crs_transform <- function(x, call = rlang::caller_env()) {
  if (is_gee(x)) return(x)
  if (is.character(x) && length(x) == 1) {
    x <- gsub("^\\s*\\[|\\]\\s*$", "", x)
    x <- suppressWarnings(as.numeric(strsplit(x, ",", fixed = TRUE)[[1]]))
  }
  if (is.list(x)) x <- unlist(x)
  if (!is.numeric(x) || length(x) != 6 || anyNA(x)) {
    cli::cli_abort("{.arg crs_transform} must be 6 numbers.", call = call)
  }
  as.list(as.numeric(x))
}

#' Format a large number as an int64 JSON string (no scientific notation)
#' @keywords internal
#' @noRd
int64_string <- function(x) {
  formatC(floor(x), format = "f", digits = 0, big.mark = "")
}

#' @keywords internal
#' @noRd
assert_count <- function(x, arg = rlang::caller_arg(x), null_ok = FALSE, call = rlang::caller_env()) {
  if (null_ok && is.null(x)) return(invisible(x))
  if (!is.numeric(x) || length(x) != 1 || is.na(x) || x <= 0 || x != round(x)) {
    cli::cli_abort("{.arg {arg}} must be a single positive integer.", call = call)
  }
  invisible(x)
}

#' @keywords internal
#' @noRd
assert_priority <- function(x, arg = rlang::caller_arg(x), call = rlang::caller_env()) {
  if (is.null(x)) return(invisible(x))
  if (!is.numeric(x) || length(x) != 1 || is.na(x) || x < 0 || x > 9999 || x != round(x)) {
    cli::cli_abort("{.arg {arg}} must be an integer between 0 and 9999.", call = call)
  }
  invisible(x)
}

#' A random UUID (version 4), used as `requestId`
#' @keywords internal
#' @noRd
uuid4 <- function() {
  b <- as.integer(openssl::rand_bytes(16))
  b[7] <- bitwOr(bitwAnd(b[7], 0x0f), 0x40)
  b[9] <- bitwOr(bitwAnd(b[9], 0x3f), 0x80)
  h <- sprintf("%02x", b)
  paste(
    paste(h[1:4], collapse = ""), paste(h[5:6], collapse = ""), paste(h[7:8], collapse = ""),
    paste(h[9:10], collapse = ""), paste(h[11:16], collapse = ""),
    sep = "-"
  )
}

#' Send an export request and return the task
#'
#' The `requestId` makes the request idempotent, so retries (HTTP 429/502/503/504)
#' cannot start the same export twice.
#' @keywords internal
#' @noRd
start_export <- function(endpoint, request, destination = NULL, call = rlang::caller_env()) {
  request$expression <- gee_encode(request$expression)
  request$requestId <- uuid4()
  operation <- gee_request(endpoint, body = request, call = call) |>
    gee_perform_json()
  task <- new_gee_task(operation)
  task$destination <- destination
  if (!gee_quiet()) {
    cli::cli_inform(c("v" = "Started task {.val {task$description}} ({.field id}: {task$id})."))
  }
  invisible(task)
}

# -- Tasks ---------------------------------------------------------------------

# Operation state -> task state, as shown in the Code Editor and the Python
# client (`TASK_TO_OPERATION_STATE` in `ee/_cloud_api_utils.py`).
.task_states <- c(
  PENDING = "READY", RUNNING = "RUNNING", CANCELLING = "CANCEL_REQUESTED",
  SUCCEEDED = "COMPLETED", CANCELLED = "CANCELLED", FAILED = "FAILED"
)

.task_active_states <- c("READY", "RUNNING", "CANCEL_REQUESTED")

#' Convert an `Operation` to a `gee_task`
#' @keywords internal
#' @noRd
new_gee_task <- function(operation) {
  md <- operation$metadata %||% list()
  # A task that was just created has no state yet: it waits in the queue.
  state <- if (is.null(md$state) && !isTRUE(operation$done)) "READY" else unname(.task_states[md$state %||% ""])
  if (length(state) == 0 || is.na(state)) state <- "UNKNOWN"
  error <- if (isTRUE(operation$done)) operation$error$message
  structure(
    list(
      id = sub("^.*operations/", "", operation$name),
      name = operation$name,
      description = md$description %||% NA_character_,
      type = md$type %||% NA_character_,
      state = state,
      progress = as.numeric(md$progress %||% NA),
      created = parse_timestamp(md$createTime),
      updated = parse_timestamp(md$updateTime),
      started = parse_timestamp(md$startTime),
      eecu_seconds = as.numeric(md$batchEecuUsageSeconds %||% NA),
      destination_uris = unlist(md$destinationUris) %||% character(0),
      error_message = error %||% NA_character_,
      operation = operation
    ),
    class = "gee_task"
  )
}

#' RFC 3339 timestamp -> POSIXct (UTC)
#' @keywords internal
#' @noRd
parse_timestamp <- function(x) {
  # Tasks that have not started report the Unix epoch as start time.
  if (is.null(x) || grepl("^1970-01-01T00:00:00", x)) {
    return(as.POSIXct(NA_real_, origin = "1970-01-01", tz = "UTC"))
  }
  x <- sub("Z$", "", x)
  as.POSIXct(x, format = "%Y-%m-%dT%H:%M:%OS", tz = "UTC")
}

#' Operation name of a task, task id or operation name
#' @keywords internal
#' @noRd
operation_name <- function(task, arg = rlang::caller_arg(task), call = rlang::caller_env()) {
  if (inherits(task, "gee_task")) return(task$name)
  if (!is.character(task) || length(task) != 1 || is.na(task) || !nzchar(task)) {
    cli::cli_abort(
      "{.arg {arg}} must be a {.cls gee_task}, a task id or an operation name, not {.obj_type_friendly {task}}.",
      call = call
    )
  }
  if (grepl("^projects/[^/]+/operations/", task)) return(task)
  paste0("projects/", gee_project(call = call), "/operations/", task)
}

#' Follow, list and cancel export tasks
#'
#' Exports run as batch tasks on the Earth Engine servers.
#' `gee_task_status()` gets the current state of a task, `gee_task_list()`
#' lists your recent tasks, `gee_task_cancel()` cancels a task, and
#' `gee_task_wait()` waits until a task finishes.
#'
#' The state of a task is one of `"READY"` (waiting in the queue),
#' `"RUNNING"`, `"COMPLETED"`, `"FAILED"`, `"CANCEL_REQUESTED"` or
#' `"CANCELLED"`, as in the Earth Engine Code Editor.
#'
#' @param task A task returned by an export function (e.g.
#'   [gee_export_image_to_drive()]), a task id, or an operation name
#'   (`"projects/<project>/operations/<id>"`).
#'
#' @returns
#' - `gee_task_status()`, `gee_task_cancel()` and `gee_task_wait()`: a
#'   `gee_task` object, a list with the task `id`, operation `name`,
#'   `description`, `type`, `state`, `progress` (0 to 1), timestamps
#'   (`created`, `updated`, `started`), `eecu_seconds` (compute used),
#'   `destination_uris` (links to the outputs, once completed),
#'   `error_message` and the raw `operation`. Download the files of a
#'   completed Drive or Cloud Storage export with [gee_task_download()].
#' - `gee_task_list()`: a data frame with one row per task.
#' @family export
#' @name gee_task
#' @examplesIf gee_is_initialized()
#' gee_task_list(state = "RUNNING")
#'
#' task <- gee_image("USGS/SRTMGL1_003") |>
#'   gee_export_image_to_drive("dem", region = c(-4, 40, -3.5, 40.5), scale = 90)
#' gee_task_status(task)
#' gee_task_wait(task)
NULL

#' @rdname gee_task
#' @export
gee_task_status <- function(task) {
  name <- operation_name(task)
  out <- gee_request_resource(name) |>
    gee_perform_json() |>
    new_gee_task()
  if (inherits(task, "gee_task")) out$destination <- task$destination
  out
}

#' @rdname gee_task
#' @param state Optional character vector: keep only the tasks in these
#'   states.
#' @param n Maximum number of tasks to return (most recent first).
#' @export
gee_task_list <- function(state = NULL, n = Inf) {
  assert_character(state, null_ok = TRUE)
  assert_number(n, positive = TRUE)
  if (!is.null(state)) {
    state <- toupper(state)
    known <- c(unname(.task_states), "UNKNOWN")
    bad <- setdiff(state, known)
    if (length(bad) > 0) {
      cli::cli_abort(
        c("Unknown task state{?s} {.val {bad}}.", "i" = "Use {.or {.val {known}}}."),
        call = NULL
      )
    }
  }
  tasks <- list()
  token <- NULL
  repeat {
    query <- list(pageSize = 500)
    query$pageToken <- token
    page <- gee_request("operations", query = query) |>
      gee_perform_json()
    page_tasks <- lapply(page$operations %||% list(), new_gee_task)
    if (!is.null(state)) {
      page_tasks <- Filter(function(t) t$state %in% state, page_tasks)
    }
    tasks <- c(tasks, page_tasks)
    token <- page$nextPageToken
    if (is.null(token) || !nzchar(token) || length(tasks) >= n) break
  }
  if (length(tasks) > n) tasks <- tasks[seq_len(n)]
  tasks_data_frame(tasks)
}

#' @rdname gee_task
#' @export
gee_task_cancel <- function(task) {
  name <- operation_name(task)
  gee_request_resource(paste0(name, ":cancel"), body = empty_object()) |>
    gee_perform_json()
  out <- gee_task_status(task)
  if (!gee_quiet()) {
    cli::cli_inform(c("v" = "Cancelling task {.val {out$description}} ({.field state}: {out$state})."))
  }
  invisible(out)
}

#' @rdname gee_task
#' @param timeout Maximum time to wait, in seconds. An error is raised when
#'   the task has not finished by then (the task keeps running).
#' @param interval Seconds between status checks.
#' @param quiet Logical. Suppress progress messages? Defaults to the
#'   `gee4r.quiet` option.
#' @details `gee_task_wait()` raises an error when the task fails or is
#'   cancelled, with the error message from the server.
#' @export
gee_task_wait <- function(task, timeout = Inf, interval = 5, quiet = NULL) {
  name <- operation_name(task)
  if (inherits(task, "gee_task")) name <- task
  assert_number(timeout, positive = TRUE)
  assert_number(interval)
  if (interval < 0) cli::cli_abort("{.arg interval} must not be negative.", call = NULL)
  quiet <- gee_quiet(quiet)
  start <- Sys.time()
  last_state <- NULL
  repeat {
    status <- gee_task_status(name)
    if (!quiet && !identical(status$state, last_state)) {
      cli::cli_inform("Task {.val {status$description}}: {status$state}.")
      last_state <- status$state
    }
    if (!status$state %in% .task_active_states) break
    elapsed <- as.numeric(difftime(Sys.time(), start, units = "secs"))
    if (elapsed + interval > timeout) {
      cli::cli_abort(
        c(
          "Task {.val {status$description}} did not finish in {timeout} second{?s}.",
          "i" = "It is still {status$state}. Check it later with {.code gee_task_status(\"{status$id}\")}."
        ),
        class = "gee4r_task_timeout",
        call = NULL
      )
    }
    Sys.sleep(interval)
  }
  if (status$state == "FAILED") {
    cli::cli_abort(
      c("Task {.val {status$description}} failed.", "x" = "{status$error_message}"),
      class = "gee4r_task_failed",
      call = NULL
    )
  }
  if (status$state == "CANCELLED") {
    cli::cli_abort(
      "Task {.val {status$description}} was cancelled.",
      class = "gee4r_task_cancelled",
      call = NULL
    )
  }
  if (!quiet && length(status$destination_uris) > 0) {
    cli::cli_inform(c("i" = "Output: {.url {status$destination_uris}}"))
  }
  invisible(status)
}

#' Tasks as a data frame
#' @keywords internal
#' @noRd
tasks_data_frame <- function(tasks) {
  col <- function(field, empty) {
    if (length(tasks) == 0) return(empty)
    do.call(c, lapply(tasks, `[[`, field))
  }
  na_time <- as.POSIXct(numeric(0), origin = "1970-01-01", tz = "UTC")
  df <- data.frame(
    id = col("id", character(0)),
    description = col("description", character(0)),
    type = col("type", character(0)),
    state = col("state", character(0)),
    progress = col("progress", numeric(0)),
    created = col("created", na_time),
    updated = col("updated", na_time),
    eecu_seconds = col("eecu_seconds", numeric(0)),
    error_message = col("error_message", character(0)),
    stringsAsFactors = FALSE
  )
  df$destination_uris <- lapply(tasks, `[[`, "destination_uris")
  attr(df$created, "tzone") <- "UTC"
  attr(df$updated, "tzone") <- "UTC"
  df
}

#' @export
format.gee_task <- function(x, ...) {
  lines <- c(
    sprintf("<gee_task> %s", x$description),
    sprintf("  id:      %s", x$id),
    sprintf("  type:    %s", x$type),
    sprintf("  state:   %s", x$state)
  )
  if (!is.na(x$progress) && x$state == "RUNNING") {
    lines <- c(lines, sprintf("  progress: %.0f%%", 100 * x$progress))
  }
  if (!is.na(x$created)) {
    lines <- c(lines, sprintf("  created: %s", format(x$created, "%Y-%m-%d %H:%M:%S UTC")))
  }
  if (!is.na(x$eecu_seconds)) {
    lines <- c(lines, sprintf("  EECU-seconds: %s", format(x$eecu_seconds)))
  }
  if (length(x$destination_uris) > 0) {
    lines <- c(lines, sprintf("  output:  %s", x$destination_uris))
  }
  if (!is.na(x$error_message)) {
    lines <- c(lines, sprintf("  error:   %s", x$error_message))
  }
  lines
}

#' @export
print.gee_task <- function(x, ...) {
  cat(format(x), sep = "\n")
  invisible(x)
}
