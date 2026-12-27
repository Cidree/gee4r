# -----------------------------------------------------------------------------
# Thumbnails, animations and download URLs (projects.thumbnails,
# videoThumbnails, filmstripThumbnails, tables), as `Image.getThumbURL()`,
# `ImageCollection.getVideoThumbURL()`, ... in the Python client.
# -----------------------------------------------------------------------------

#' Thumbnail URL of an image
#'
#' Renders an image (or a mosaic of an image collection, or drawn features)
#' as a PNG or JPEG and returns a URL to it, like `getThumbURL()` in the
#' JavaScript and Python clients. The URL can be opened without credentials,
#' for example in a browser or with [utils::download.file()]. Anyone with
#' the URL can use it, and the requests are billed to your project: share it
#' only with people you trust. Use [gee_thumbnail()] to download and plot it
#' in one step.
#'
#' Thumbnails are meant for quick looks: Earth Engine limits them to about
#' 32 MB and 10000 pixels per side. Use [gee_as_terra()] to download data.
#'
#' @param x An `Image`, `ImageCollection` (mosaicked), `FeatureCollection`,
#'   `Feature` or `Geometry` (drawn).
#' @param vis Named list of visualization parameters, as in [gee_add_layer()].
#'   For images: `bands`, `min`, `max`, `gain`, `bias`, `gamma`, `palette`,
#'   `opacity`, `force_rgb_output`, `classes`, and `stretch` (computed in
#'   `region`). For features: `color`, `point_radius`,
#'   `stroke_width`.
#' @param region Area to render: an sf/sfc object, a bounding box
#'   (`c(xmin, ymin, xmax, ymax)` in longitude/latitude, `sf::st_bbox()`,
#'   `terra::SpatExtent`), a GeoJSON geometry or an Earth Engine geometry.
#'   By default, the whole image.
#' @param dimensions Size of the output in pixels: one number (the longest
#'   side), `c(width, height)` or `"WIDTHxHEIGHT"`.
#' @param scale Pixel size in meters.
#' @param crs Coordinate reference system of the output, e.g. `"EPSG:3857"`.
#' @param crs_transform Affine transform of the output grid (6 numbers), used
#'   with `crs`.
#' @param format Image format: `"auto"` (JPEG, or PNG when there are
#'   transparent pixels), `"png"` or `"jpg"`.
#'
#' @returns A URL (character string).
#' @family thumbnails
#' @seealso [gee_tile_url()] for interactive maps.
#' @export
#' @examplesIf gee_is_initialized()
#' dem <- gee_image("USGS/SRTMGL1_003")
#' gee_thumbnail_url(
#'   dem,
#'   vis = list(min = 0, max = 3000, palette = c("black", "white")),
#'   region = c(-4, 40, -3, 41),
#'   dimensions = 512
#' )
gee_thumbnail_url <- function(x, vis = list(), region = NULL, dimensions = NULL, scale = NULL,
                              crs = NULL, crs_transform = NULL, format = c("auto", "png", "jpg")) {
  assert_gee(x)
  assert_vis(vis)
  format <- rlang::arg_match(format)
  assert_spatial_args(scale, crs, crs_transform)
  region <- thumb_region(region)
  vis <- stretch_vis(list(x), vis, region)
  if (gee_is(x, c("FeatureCollection", "Feature", "Geometry"))) {
    # Features are drawn first: the result is an image.
    img <- visualize_for_map(x, vis)
    img <- prepare_image_for_export(img, region, scale, crs, crs_transform, dimensions)
  } else {
    if (gee_is(x, "ImageCollection")) {
      x <- gee_invoke("ImageCollection.mosaic", collection = x)
    }
    if (!gee_is(x, "Image")) {
      cli::cli_abort("Cannot make a thumbnail of {.cls {gee_type(x)}} objects.", call = NULL)
    }
    img <- prepare_image_for_export(x, region, scale, crs, crs_transform, dimensions)
    img <- visualize_for_map(img, vis)
  }
  body <- list(
    expression = gee_encode(img),
    fileFormat = thumb_file_format(format),
    filenamePrefix = NULL,
    bandIds = list()
  )
  create_pixels_url("thumbnails", body)
}

#' Animated GIF and filmstrip of an image collection
#'
#' `gee_video_thumbnail_url()` renders the images of a collection as the
#' frames of an animated GIF, and `gee_filmstrip_thumbnail_url()` as one
#' image with the frames stacked vertically, like `getVideoThumbURL()` and
#' `getFilmstripThumbURL()` in the JavaScript and Python clients. The URL can
#' be opened without credentials. Anyone with the URL can use it, and the
#' requests are billed to your project: share it only with people you trust.
#'
#' The visualization and region are applied to every image. The frames must
#' be RGB images: give three `bands`, or one band with a `palette`. Limit the
#' collection first (e.g. with [gee_collection_limit()] or
#' [gee_collection_filter_date()]): Earth Engine renders at most a few hundred
#' frames.
#'
#' @inheritParams gee_thumbnail_url
#' @param x An `ImageCollection`.
#' @param vis Named list of visualization parameters (`bands`, `min`, `max`,
#'   `gain`, `bias`, `gamma`, `palette`, `opacity`, `force_rgb_output`,
#'   `classes`). With `stretch = "percentile"`, all the frames share one
#'   range, computed in `region`, as in [gee_map_collection()].
#' @param frames_per_second Animation speed (frames per second).
#' @param format Image format of the filmstrip: `"png"` or `"jpg"`.
#'
#' @returns A URL (character string).
#' @family thumbnails
#' @export
#' @examplesIf gee_is_initialized()
#' s2 <- gee_image_collection("COPERNICUS/S2_SR_HARMONIZED") |>
#'   gee_collection_filter_bounds(c(-3.8, 40.3, -3.6, 40.5)) |>
#'   gee_collection_filter_date("2024-06-01", "2024-09-01") |>
#'   gee_collection_limit(10)
#' gee_video_thumbnail_url(
#'   s2,
#'   vis = list(bands = c("B4", "B3", "B2"), min = 0, max = 3000),
#'   region = c(-3.8, 40.3, -3.6, 40.5),
#'   dimensions = 400,
#'   frames_per_second = 2
#' )
gee_video_thumbnail_url <- function(x, vis = list(), region = NULL, dimensions = NULL, scale = NULL,
                                    crs = NULL, crs_transform = NULL, frames_per_second = NULL) {
  assert_number(frames_per_second, null_ok = TRUE, positive = TRUE)
  collection <- prepare_collection_for_thumbnail(x, vis, region, dimensions, scale, crs, crs_transform)
  body <- list(expression = gee_encode(collection), fileFormat = "GIF")
  if (!is.null(frames_per_second)) {
    body$videoOptions <- list(framesPerSecond = frames_per_second)
  }
  create_pixels_url("videoThumbnails", body)
}

#' @rdname gee_video_thumbnail_url
#' @export
gee_filmstrip_thumbnail_url <- function(x, vis = list(), region = NULL, dimensions = NULL, scale = NULL,
                                        crs = NULL, crs_transform = NULL, format = c("png", "jpg")) {
  format <- rlang::arg_match(format)
  collection <- prepare_collection_for_thumbnail(x, vis, region, dimensions, scale, crs, crs_transform)
  body <- list(
    expression = gee_encode(collection),
    fileFormat = thumb_file_format(format),
    # The only orientation Earth Engine supports.
    orientation = "VERTICAL"
  )
  create_pixels_url("filmstripThumbnails", body)
}

#' Download URL of an image or a feature collection
#'
#' Returns a URL to download a small image as GeoTIFF or NumPy files, or a
#' feature collection as CSV, GeoJSON, KML or KMZ, like `getDownloadURL()`
#' in the JavaScript and Python clients. The URL can be opened without
#' credentials. Anyone with the URL can use it, and the requests are billed
#' to your project: share it only with people you trust.
#'
#' Earth Engine limits these downloads to 32 MB (and 10000 pixels per side
#' for images). For larger data, use [gee_as_terra()], [gee_as_sf()] or an
#' export task (e.g. [gee_export_image_to_drive()]).
#'
#' @param x An `Image` or `FeatureCollection`.
#' @param region,scale,crs,crs_transform,dimensions Images only: area and
#'   pixel grid of the download (see [gee_thumbnail_url()]). `scale` is
#'   ignored when `dimensions` is given.
#' @param bands Images only: names of the bands to download (all by default).
#' @param format For images: `"zip"` (GeoTIFF files in a zip file, the
#'   default), `"geotiff"` (one GeoTIFF file) or `"npy"` (NumPy). For feature
#'   collections: `"csv"` (the default), `"geojson"`, `"kml"` or `"kmz"`.
#' @param file_per_band Images with `format = "zip"` only: one GeoTIFF per
#'   band (`TRUE`, the default) or one multiband GeoTIFF (`FALSE`)?
#' @param name Base name of the downloaded files.
#' @param selectors Feature collections only: names of the properties to
#'   download (all by default).
#'
#' @returns A URL (character string).
#' @family thumbnails
#' @export
#' @examplesIf gee_is_initialized()
#' dem <- gee_image("USGS/SRTMGL1_003")
#' url <- gee_download_url(dem, region = c(-4, 40, -3.9, 40.1), scale = 90, format = "geotiff")
#' f <- tempfile(fileext = ".tif")
#' download.file(url, f, mode = "wb")
#' terra::rast(f)
#'
#' countries <- gee_feature_collection("USDOS/LSIB_SIMPLE/2017")
#' gee_download_url(countries, format = "geojson", selectors = c("country_na", "wld_rgn"))
gee_download_url <- function(x, region = NULL, scale = NULL, crs = NULL, crs_transform = NULL,
                             dimensions = NULL, bands = NULL, format = NULL, file_per_band = TRUE,
                             name = NULL, selectors = NULL) {
  assert_gee(x)
  assert_string(format, null_ok = TRUE)
  assert_string(name, null_ok = TRUE)
  if (gee_is(x, "FeatureCollection")) {
    image_args <- c(
      region = !is.null(region), scale = !is.null(scale), crs = !is.null(crs),
      crs_transform = !is.null(crs_transform), dimensions = !is.null(dimensions),
      bands = !is.null(bands)
    )
    if (any(image_args)) {
      bad <- names(image_args)[image_args]
      cli::cli_abort("{.arg {bad}} can only be used with images.", call = NULL)
    }
    return(table_download_url(x, format %||% "csv", selectors, name))
  }
  if (!gee_is(x, "Image")) {
    cli::cli_abort(
      "{.arg x} must be an {.cls Image} or a {.cls FeatureCollection}, not {.cls {gee_type(x)}}.",
      call = NULL
    )
  }
  if (!is.null(selectors)) {
    cli::cli_abort("{.arg selectors} can only be used with feature collections.", call = NULL)
  }
  image_download_url(
    x, region, scale, crs, crs_transform, dimensions, bands,
    format %||% "zip", file_per_band, name
  )
}

#' Download and plot a thumbnail
#'
#' Renders `x` with [gee_thumbnail_url()], downloads the image and plots it.
#' A quick way to look at an Earth Engine image without making a map.
#'
#' @param x An `Image`, `ImageCollection` (mosaicked), `FeatureCollection`,
#'   `Feature` or `Geometry`.
#' @param ... Arguments passed to [gee_thumbnail_url()]: `vis`, `region`,
#'   `dimensions`, `scale`, `crs`, `crs_transform`.
#' @param file Path of the downloaded image. A temporary file by default.
#' @param format Image format: `"png"` or `"jpg"`.
#' @param plot Logical. Plot the image (with [terra::plotRGB()])?
#'
#' @returns The path of the downloaded image, invisibly.
#' @family thumbnails
#' @export
#' @examplesIf gee_is_initialized()
#' dem <- gee_image("USGS/SRTMGL1_003")
#' gee_thumbnail(
#'   dem,
#'   vis = list(min = 0, max = 2500, palette = terrain.colors(10)),
#'   region = c(-10, 36, 4, 44),
#'   dimensions = 600
#' )
gee_thumbnail <- function(x, ..., file = NULL, format = c("png", "jpg"), plot = TRUE) {
  format <- rlang::arg_match(format)
  assert_string(file, null_ok = TRUE)
  assert_flag(plot)
  url <- gee_thumbnail_url(x, ..., format = format)
  file <- file %||% tempfile(fileext = paste0(".", format))
  resp <- httr2::request(url) |>
    httr2::req_user_agent(gee_user_agent()) |>
    httr2::req_retry(max_tries = 3, is_transient = function(resp) httr2::resp_status(resp) %in% c(429, 502, 503, 504)) |>
    httr2::req_perform()
  writeBin(httr2::resp_body_raw(resp), file)
  if (plot) plot_thumbnail(file)
  invisible(file)
}

# -- `$` methods (JavaScript / Python style) -----------------------------------

#' `$getThumbURL()`, `$getDownloadURL()`, ...: accept the parameters as one
#' list, as in the JavaScript and Python clients, or as named arguments.
#' @keywords internal
#' @noRd
params_method <- function(fn) {
  force(fn)
  function(x, ...) {
    args <- list(...)
    if (length(args) == 1 && is.null(names(args)) && is.list(args[[1]]) && !is_gee(args[[1]])) {
      args <- args[[1]]
    }
    call_with_params(gee_fun(fn), x, args)
  }
}

#' Call a thumbnail function with JavaScript/Python-style parameters
#'
#' Visualization parameters go to `vis`, camelCase names are translated
#' (`crsTransform`, `framesPerSecond`, `filePerBand`) and Python format names
#' (`"ZIPPED_GEO_TIFF"`, ...) are mapped to the R ones.
#' @keywords internal
#' @noRd
call_with_params <- function(fn, x, args) {
  if (length(args) > 0 && (is.null(names(args)) || any(!nzchar(names(args))))) {
    cli::cli_abort("All parameters must be named.", call = NULL)
  }
  fmls <- names(formals(fn))
  if ("vis" %in% fmls) {
    vis_names <- c(.vis_image_params, .vis_feature_params, "stretch")
    is_vis <- names(args) %in% vis_names | to_camel(names(args)) %in% vis_names
    vis <- c(args$vis, args[is_vis])
    args <- args[!is_vis & names(args) != "vis"]
    if (length(vis) > 0) args$vis <- vis
  }
  nms <- names(args)
  snake <- to_snake(nms)
  nms[!nms %in% fmls & snake %in% fmls] <- snake[!nms %in% fmls & snake %in% fmls]
  names(args) <- nms
  if (is.character(args$format)) {
    fmt <- toupper(args$format)
    if (fmt %in% c("ZIPPED_GEO_TIFF", "ZIPPED_GEO_TIFF_PER_BAND")) {
      args$file_per_band <- fmt == "ZIPPED_GEO_TIFF_PER_BAND"
    }
    args$format <- switch(fmt,
      ZIPPED_GEO_TIFF = ,
      ZIPPED_GEO_TIFF_PER_BAND = "zip",
      GEO_TIFF = "geotiff",
      JPEG = "jpg",
      JSON = "geojson",
      tolower(args$format)
    )
  }
  unknown <- setdiff(names(args), fmls)
  if (length(unknown) > 0) {
    cli::cli_abort("Unknown parameter{?s}: {.arg {unknown}}.", call = NULL)
  }
  do.call(fn, c(list(x), args))
}

#' `FeatureCollection$getDownloadURL(filetype, selectors, filename)`
#' @keywords internal
#' @noRd
fc_get_download_url <- function(x, filetype = NULL, selectors = NULL, filename = NULL) {
  if (is.character(filetype)) filetype <- tolower(filetype)
  if (identical(filetype, "json")) filetype <- "geojson"
  if (is.character(selectors) && length(selectors) == 1) {
    selectors <- strsplit(selectors, ",", fixed = TRUE)[[1]]
  }
  gee_download_url(x, format = filetype, selectors = selectors, name = filename)
}

image_get_thumb_url <- params_method("gee_thumbnail_url")
image_get_download_url <- params_method("gee_download_url")
collection_get_video_thumb_url <- params_method("gee_video_thumbnail_url")
collection_get_filmstrip_thumb_url <- params_method("gee_filmstrip_thumbnail_url")

# -- Internals -----------------------------------------------------------------

#' Create a thumbnail/table resource and return its public URL
#' @keywords internal
#' @noRd
create_pixels_url <- function(endpoint, body, method = "getPixels", call = rlang::caller_env()) {
  res <- gee_request(endpoint, body = body, query = list(fields = "name"), call = call) |>
    gee_perform_json()
  sprintf("%s/v1/%s:%s", gee_base_url(), res$name, method)
}

#' Thumbnail format -> `ImageFileFormat`
#' @keywords internal
#' @noRd
thumb_file_format <- function(format) {
  switch(format, auto = "AUTO_JPEG_PNG", png = "PNG", jpg = "JPEG")
}

#' Apply region, grid and visualization to every image of a collection
#'
#' As `ImageCollection._apply_preparation_function()` in the Python client:
#' the collection is mapped only when there is something to apply.
#' @keywords internal
#' @noRd
prepare_collection_for_thumbnail <- function(x, vis, region, dimensions, scale, crs, crs_transform,
                                             call = rlang::caller_env()) {
  assert_gee(x, "ImageCollection", call = call)
  assert_vis(vis, call = call)
  assert_spatial_args(scale, crs, crs_transform, call = call)
  if (!is.null(dimensions)) parse_dimensions(dimensions, call = call)
  region <- thumb_region(region)
  nothing <- length(vis) == 0 && is.null(region) && is.null(dimensions) && is.null(scale) &&
    is.null(crs) && is.null(crs_transform)
  if (nothing) return(x)
  if (!is.null(vis$stretch)) {
    images <- lapply(collection_images(x, call = call), `[[`, "image")
    vis <- stretch_vis(images, vis, region %||% x, call = call)
  }
  gee_collection_map(x, function(img) {
    img <- prepare_image_for_export(img, region, scale, crs, crs_transform, dimensions)
    visualize_for_map(img, vis)
  })
}

#' Image download URL (`Image.getDownloadURL()`)
#' @keywords internal
#' @noRd
image_download_url <- function(x, region, scale, crs, crs_transform, dimensions, bands, format,
                               file_per_band, name, call = rlang::caller_env()) {
  format <- rlang::arg_match(format, c("zip", "geotiff", "npy"), error_call = call)
  assert_flag(file_per_band, call = call)
  assert_character(bands, null_ok = TRUE, call = call)
  assert_spatial_args(scale, crs, crs_transform, call = call)
  if (!is.null(region) && (!is.null(scale) || !is.null(crs_transform)) && !is.null(dimensions)) {
    cli::cli_abort(
      "Cannot use {.arg region}, {.arg scale} or {.arg crs_transform}, and {.arg dimensions} together.",
      call = call
    )
  }
  file_format <- switch(format,
    zip = if (file_per_band) "ZIPPED_GEO_TIFF_PER_BAND" else "ZIPPED_GEO_TIFF",
    geotiff = "GEO_TIFF",
    npy = "NPY"
  )
  region <- thumb_region(region)
  # `scale` is ignored when `dimensions` is given.
  if (!is.null(dimensions)) scale <- NULL
  prepare <- function(img) {
    prepare_image_for_export(img, region, scale, crs, crs_transform, dimensions, call = call)
  }
  if (file_format == "ZIPPED_GEO_TIFF_PER_BAND" && length(bands) > 0) {
    # One image per band, combined: each band gets its own grid.
    images <- lapply(bands, function(b) prepare(gee_image_select(x, b)))
    img <- Reduce(function(a, b) gee_invoke("Image.addBands", dstImg = a, srcImg = b), images)
  } else {
    img <- prepare(x)
  }
  # `list(a = NULL)` keeps `a`, sent as `null` as the Python client does.
  body <- list(
    expression = gee_encode(img),
    fileFormat = file_format,
    filenamePrefix = name
  )
  if (length(bands) > 0) body$bandIds <- as.list(bands)
  create_pixels_url("thumbnails", body, call = call)
}

#' Table download URL (`FeatureCollection.getDownloadURL()`)
#' @keywords internal
#' @noRd
table_download_url <- function(x, format, selectors, filename, call = rlang::caller_env()) {
  format <- rlang::arg_match(format, c("csv", "geojson", "kml", "kmz"), error_call = call)
  assert_character(selectors, null_ok = TRUE, call = call)
  body <- list(
    expression = gee_encode(x),
    fileFormat = switch(format, geojson = "GEO_JSON", toupper(format)),
    selectors = if (!is.null(selectors)) as.list(selectors),
    filename = filename
  )
  create_pixels_url("tables", body, method = "getFeatures", call = call)
}

#' Plot a downloaded PNG/JPEG thumbnail
#' @keywords internal
#' @noRd
plot_thumbnail <- function(file) {
  rlang::check_installed("terra", reason = "to plot thumbnails.")
  r <- suppressWarnings(terra::rast(file))
  if (terra::nlyr(r) == 4) {
    # Transparent (masked) pixels are left blank.
    r <- terra::mask(r[[1:3]], r[[4]], maskvalues = 0)
  }
  if (terra::nlyr(r) >= 3) {
    terra::plotRGB(r, r = 1, g = 2, b = 3, axes = FALSE, mar = 0)
  } else {
    terra::plot(r[[1]], col = grDevices::gray.colors(256), legend = FALSE, axes = FALSE, mar = 0)
  }
  invisible()
}

#' Region of a thumbnail or download, as `Image._apply_selection_and_scale()`
#'
#' The Python client makes planar geometries: `c(xmin, ymin, xmax, ymax)` is
#' a planar rectangle and a GeoJSON geometry gets `geodesic = FALSE`. Other
#' spatial objects go through [gee_geometry()].
#' @keywords internal
#' @noRd
thumb_region <- function(region) {
  if (is.null(region) || is_gee(region)) return(region)
  if (is.numeric(region) && length(region) == 4 && !inherits(region, c("bbox", "sfg"))) {
    return(gee_invoke(
      "GeometryConstructors.Rectangle",
      coordinates = as.list(unname(region)), geodesic = FALSE
    ))
  }
  if (is.character(region) && length(region) == 1) {
    region <- jsonlite::parse_json(region, simplifyVector = FALSE)
  }
  if (is.list(region) && !is.null(region$type)) {
    return(gee_geometry(region, geodesic = FALSE))
  }
  gee_geometry(region)
}

#' @keywords internal
#' @noRd
assert_vis <- function(vis, call = rlang::caller_env()) {
  if (!is.list(vis) || (length(vis) > 0 && (is.null(names(vis)) || any(!nzchar(names(vis)))))) {
    cli::cli_abort("{.arg vis} must be a named list.", call = call)
  }
}

#' @keywords internal
#' @noRd
assert_spatial_args <- function(scale, crs, crs_transform, call = rlang::caller_env()) {
  assert_number(scale, null_ok = TRUE, positive = TRUE, call = call)
  assert_string(crs, null_ok = TRUE, call = call)
  if (!is.null(crs_transform) && is.null(crs)) {
    cli::cli_abort("{.arg crs} is required when {.arg crs_transform} is given.", call = call)
  }
}
