# -----------------------------------------------------------------------------
# Raster downloads (image:computePixels -> terra)
# -----------------------------------------------------------------------------

# Meters per degree used by Earth Engine to convert a scale in meters to a
# pixel size in degrees.
.meters_per_degree <- 111319.49079327357

# computePixels limits: 48 MB (uncompressed) per request, 32K pixels per side.
.max_pixels_per_side <- 32768

#' Download an image as a terra raster
#'
#' Computes the pixels of an Earth Engine image over a region and returns a
#' `terra::SpatRaster`. Large areas are split into chunks that fit the
#' limits of the Earth Engine `computePixels` endpoint (48 MB and 32K pixels
#' per side), downloaded in parallel, and assembled into one raster.
#'
#' @param x An Earth Engine `Image`. For an `ImageCollection`, reduce it first
#'   (e.g. with [gee_image_collection_median()], [gee_image_collection_mosaic()]
#'   or [gee_collection_first()]).
#' @param region Area to download: an sf/sfc object, a bounding box
#'   (`sf::st_bbox()`, `terra::SpatExtent` or `c(xmin, ymin, xmax, ymax)` in
#'   longitude/latitude), a `duckspatial_df`, or an Earth Engine geometry,
#'   feature or feature collection (its bounding box is computed on the
#'   server).
#' @param scale Pixel size in meters, as in Earth Engine. For geographic
#'   coordinate systems it is converted to degrees at the equator.
#' @param resolution Pixel size in units of `crs` (alternative to `scale`).
#' @param crs Coordinate reference system of the output, e.g. `"EPSG:32630"`.
#'   Defaults to the CRS of `region`, or EPSG:4326.
#' @param bands Optional band names to download (all bands by default).
#' @param na_value Optional value to write in masked pixels. When given,
#'   masked pixels are set to this value on the server and flagged as `NA`.
#' @param file Optional path to write the result (any format supported by
#'   [terra::writeRaster()]). By default the raster stays in temporary files.
#' @param overwrite Logical. Overwrite `file` if it exists?
#' @param max_active Maximum number of parallel requests.
#' @param quiet Logical. Suppress the progress bar and messages?
#'
#' @returns A `terra::SpatRaster`.
#' @family download
#' @export
#' @examplesIf gee_is_initialized()
#' dem <- gee_image("USGS/SRTMGL1_003")
#' r <- gee_as_terra(dem, region = c(-4, 40, -3.5, 40.5), scale = 90)
#' terra::plot(r)
gee_as_terra <- function(x, region, scale = NULL, resolution = NULL, crs = NULL, bands = NULL,
                         na_value = NULL, file = NULL, overwrite = FALSE,
                         max_active = gee_option("max_active", 4L), quiet = NULL) {
  rlang::check_installed(c("terra", "sf"), reason = "to download rasters.")
  quiet <- gee_quiet(quiet)
  if (gee_is(x, "ImageCollection")) {
    cli::cli_abort(
      c(
        "{.arg x} is an {.cls ImageCollection}; reduce it to one image first.",
        "i" = "For example with {.fn gee_image_collection_median}, {.fn gee_image_collection_mosaic} or {.fn gee_collection_first}."
      ),
      call = NULL
    )
  }
  assert_gee(x, "Image")
  rlang::check_required(region)
  assert_number(scale, null_ok = TRUE, positive = TRUE)
  assert_number(resolution, null_ok = TRUE, positive = TRUE)
  assert_string(crs, null_ok = TRUE)
  assert_character(bands, null_ok = TRUE)
  assert_number(na_value, null_ok = TRUE)
  assert_string(file, null_ok = TRUE)
  assert_flag(overwrite)
  assert_number(max_active, positive = TRUE)
  if (is.null(scale) && is.null(resolution)) {
    cli::cli_abort("Provide the pixel size with {.arg scale} (meters) or {.arg resolution}.", call = NULL)
  }
  if (!is.null(file) && file.exists(file) && !overwrite) {
    cli::cli_abort("{.path {file}} already exists. Use {.code overwrite = TRUE}.", call = NULL)
  }

  if (!is.null(bands)) x <- gee_image_select(x, bands)
  if (!is.null(na_value)) {
    x <- gee_image_unmask(x, value = na_value, same_footprint = FALSE)
  }

  target <- resolve_region(region, crs)
  res <- resolution %||% scale_to_resolution(scale, target$crs)
  grid <- snap_grid(target$bbox, res)

  meta <- gee_get_info(gee_dictionary(list(
    names = gee_image_band_names(x),
    types = gee_image_band_types(x)
  )), simplify = FALSE) |>
    unclass()
  band_names <- unlist(meta$names)
  if (length(band_names) == 0) {
    cli::cli_abort("The image has no bands.", call = NULL)
  }
  bytes <- max(vapply(meta$types, pixel_type_bytes, numeric(1))) * length(band_names)
  chunks <- plan_chunks(
    grid$width, grid$height,
    bytes_per_pixel = bytes,
    max_bytes = gee_option("max_request_mb", 32) * 1024^2
  )

  if (!quiet) {
    cli::cli_inform(
      "Downloading {grid$width} x {grid$height} pixels ({length(band_names)} band{?s}) in {nrow(chunks)} request{?s}."
    )
  }

  expression <- gee_encode(x)
  dir <- file.path(tempdir(), "gee4r")
  dir.create(dir, showWarnings = FALSE, recursive = TRUE)
  paths <- tempfile("chunk_", tmpdir = dir, fileext = rep(".tif", nrow(chunks)))
  reqs <- lapply(seq_len(nrow(chunks)), function(i) {
    ch <- chunks[i, ]
    gee_request("image:computePixels", body = list(
      expression = expression,
      fileFormat = "GEO_TIFF",
      grid = pixel_grid(grid, res, ch, target)
    ))
  })
  resps <- if (length(reqs) == 1) {
    list(httr2::req_perform(reqs[[1]], path = paths[1]))
  } else {
    httr2::req_perform_parallel(
      reqs,
      paths = paths,
      on_error = "stop",
      progress = !quiet,
      max_active = max_active
    )
  }
  save_bodies(resps, paths)

  r <- if (length(paths) == 1) {
    terra::rast(paths)
  } else {
    terra::vrt(paths, filename = tempfile("mosaic_", tmpdir = dir, fileext = ".vrt"))
  }
  if (!is.null(na_value)) terra::NAflag(r) <- na_value
  names(r) <- band_names
  if (!is.null(file)) {
    r <- terra::writeRaster(r, file, overwrite = overwrite, names = band_names)
  }
  r
}

#' Write response bodies that are still in memory (e.g. mocked responses)
#' @keywords internal
#' @noRd
save_bodies <- function(resps, paths) {
  for (i in seq_along(resps)) {
    body <- resps[[i]]$body
    if (is.raw(body) && !file.exists(paths[i])) writeBin(body, paths[i])
  }
  invisible(paths)
}

#' Bounding box and CRS of the area to download
#'
#' @returns `list(bbox = c(xmin, ymin, xmax, ymax), crs = <EPSG code or WKT>)`
#'   with the box in the target CRS.
#' @keywords internal
#' @noRd
resolve_region <- function(region, crs = NULL, call = rlang::caller_env()) {
  if (is_gee(region)) {
    bbox <- gee_bounds(region)
    region_crs <- "EPSG:4326"
  } else if (inherits(region, "duckspatial_df")) {
    rlang::check_installed("duckspatial")
    region <- duckspatial::ddbs_collect(region, as = "sf")
    bbox <- as.numeric(sf::st_bbox(region))
    region_crs <- crs_string(sf::st_crs(region))
  } else if (inherits(region, c("sf", "sfc", "sfg", "bbox"))) {
    bbox <- as.numeric(sf::st_bbox(region))
    region_crs <- crs_string(sf::st_crs(region))
  } else if (inherits(region, c("SpatRaster", "SpatVector"))) {
    v <- unname(as.vector(terra::ext(region)))
    bbox <- c(v[1], v[3], v[2], v[4])
    region_crs <- crs_string(sf::st_crs(terra::crs(region)))
  } else if (inherits(region, "SpatExtent") || (is.numeric(region) && length(region) == 4)) {
    v <- unname(if (inherits(region, "SpatExtent")) as.vector(region) else region)
    bbox <- if (inherits(region, "SpatExtent")) c(v[1], v[3], v[2], v[4]) else as.numeric(v)
    region_crs <- NA_character_
  } else {
    cli::cli_abort("Cannot use {.obj_type_friendly {region}} as a region.", call = call)
  }
  if (is.na(region_crs)) region_crs <- "EPSG:4326"
  target_crs <- crs %||% region_crs
  if (!same_crs(region_crs, target_crs)) {
    bbox <- project_bbox(bbox, region_crs, target_crs)
  }
  if (anyNA(bbox) || bbox[1] >= bbox[3] || bbox[2] >= bbox[4]) {
    cli::cli_abort("The region has an empty or invalid extent.", call = call)
  }
  list(bbox = bbox, crs = target_crs)
}

#' Reproject a bounding box (densified edges, so curved edges are covered)
#' @keywords internal
#' @noRd
project_bbox <- function(bbox, from, to, n = 50) {
  xs <- seq(bbox[1], bbox[3], length.out = n)
  ys <- seq(bbox[2], bbox[4], length.out = n)
  edge <- rbind(
    cbind(xs, bbox[2]), cbind(xs, bbox[4]),
    cbind(bbox[1], ys), cbind(bbox[3], ys)
  )
  pts <- sf::sf_project(sf::st_crs(from), sf::st_crs(to), edge, warn = FALSE)
  pts <- pts[stats::complete.cases(pts) & is.finite(pts[, 1]) & is.finite(pts[, 2]), , drop = FALSE]
  c(min(pts[, 1]), min(pts[, 2]), max(pts[, 1]), max(pts[, 2]))
}

#' "EPSG:xxxx" when the CRS has an EPSG code, else its WKT (NA if missing)
#' @keywords internal
#' @noRd
crs_string <- function(crs) {
  if (is.na(crs)) return(NA_character_)
  epsg <- crs$epsg
  if (!is.null(epsg) && !is.na(epsg)) return(paste0("EPSG:", epsg))
  crs$wkt
}

#' @keywords internal
#' @noRd
same_crs <- function(a, b) {
  identical(a, b) || isTRUE(sf::st_crs(a) == sf::st_crs(b))
}

#' Convert a scale in meters to a pixel size in CRS units
#' @keywords internal
#' @noRd
scale_to_resolution <- function(scale, crs) {
  if (isTRUE(sf::st_is_longlat(sf::st_crs(crs)))) {
    return(scale / .meters_per_degree)
  }
  scale
}

#' Snap a bounding box to a grid of pixel size `res`
#' @keywords internal
#' @noRd
snap_grid <- function(bbox, res) {
  xmin <- floor(bbox[1] / res) * res
  ymax <- ceiling(bbox[4] / res) * res
  width <- max(1L, as.integer(ceiling(round((bbox[3] - xmin) / res, 8))))
  height <- max(1L, as.integer(ceiling(round((ymax - bbox[2]) / res, 8))))
  list(xmin = xmin, ymax = ymax, width = width, height = height)
}

#' Bytes per pixel of an Earth Engine PixelType
#' @keywords internal
#' @noRd
pixel_type_bytes <- function(type) {
  precision <- type$precision %||% "double"
  if (precision == "float") return(4)
  if (precision == "double") return(8)
  lo <- type$min %||% -2^63
  hi <- type$max %||% 2^63
  if (lo >= 0) {
    if (hi <= 255) return(1)
    if (hi <= 65535) return(2)
    if (hi <= 4294967295) return(4)
    return(8)
  }
  if (lo >= -128 && hi <= 127) return(1)
  if (lo >= -32768 && hi <= 32767) return(2)
  if (lo >= -2147483648 && hi <= 2147483647) return(4)
  8
}

#' Split a width x height grid into chunks that fit the request limits
#'
#' @returns A data frame with `col`, `row` (0-based offsets), `width` and
#'   `height` of each chunk.
#' @keywords internal
#' @noRd
plan_chunks <- function(width, height, bytes_per_pixel, max_bytes,
                        max_side = .max_pixels_per_side) {
  max_pixels <- floor(max_bytes / bytes_per_pixel)
  if (max_pixels < 1) {
    cli::cli_abort("A single pixel is larger than the request size limit.", call = NULL)
  }
  if (width * height <= max_pixels && width <= max_side && height <= max_side) {
    return(data.frame(col = 0L, row = 0L, width = as.integer(width), height = as.integer(height)))
  }
  side <- max(1, floor(sqrt(max_pixels)))
  tile_w <- min(width, side, max_side)
  tile_h <- min(height, floor(max_pixels / tile_w), max_side)
  cols <- seq(0, width - 1, by = tile_w)
  rows <- seq(0, height - 1, by = tile_h)
  g <- expand.grid(col = cols, row = rows)
  data.frame(
    col = as.integer(g$col),
    row = as.integer(g$row),
    width = as.integer(pmin(tile_w, width - g$col)),
    height = as.integer(pmin(tile_h, height - g$row))
  )
}

#' PixelGrid of one chunk
#' @keywords internal
#' @noRd
pixel_grid <- function(grid, res, chunk, target) {
  out <- list(
    dimensions = list(width = chunk$width, height = chunk$height),
    affineTransform = list(
      scaleX = res,
      shearX = 0,
      translateX = grid$xmin + chunk$col * res,
      shearY = 0,
      scaleY = -res,
      translateY = grid$ymax - chunk$row * res
    )
  )
  if (grepl("^EPSG:[0-9]+$", target$crs)) {
    out$crsCode <- target$crs
  } else {
    out$crsWkt <- target$crs
  }
  out
}

#' Longitude/latitude bounding box of an Earth Engine object
#' @keywords internal
#' @noRd
gee_bounds <- function(x, max_error = 1000) {
  geom <- if (gee_is(x, "Geometry")) {
    x
  } else if (gee_is(x, "Collection")) {
    gee_collection_geometry(x, max_error = max_error)
  } else if (gee_is(x, "Image")) {
    gee_image_geometry(x, max_error = max_error)
  } else if (gee_is(x, "Element")) {
    gee_invoke("Feature.geometry", feature = x, maxError = max_error)
  } else {
    cli::cli_abort("Cannot compute the bounds of {.cls {gee_type(x)}}.", call = NULL)
  }
  info <- gee_get_info(gee_geometry_bounds(geom, max_error = max_error), simplify = FALSE) |>
    unclass()
  coords <- unlist(info$coordinates)
  if (length(coords) == 0) {
    cli::cli_abort("The object has an empty geometry.", call = NULL)
  }
  xy <- matrix(coords, ncol = 2, byrow = TRUE)
  c(min(xy[, 1]), max(min(xy[, 2]), -90), max(xy[, 1]), min(max(xy[, 2]), 90))
}
