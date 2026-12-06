# -----------------------------------------------------------------------------
# Interactive maps (maps.create -> XYZ tiles -> mapgl)
# -----------------------------------------------------------------------------

.vis_image_params <- c(
  "bands", "gain", "bias", "min", "max", "gamma", "opacity", "palette", "forceRgbOutput"
)
.vis_feature_params <- c("color", "pointRadius", "strokeWidth")

#' Tile URL of an Earth Engine object
#'
#' Creates an Earth Engine map and returns its XYZ tile URL template
#' (`.../tiles/{z}/{x}/{y}`), which can be used with any web map library.
#' Used by [gee_add_layer()].
#'
#' The tiles can be fetched without credentials while the map is valid:
#' anyone with the URL, or with a saved map widget that
#' contains it, can load them, and the requests are billed to your project.
#'
#' @param x An `Image`, `ImageCollection` (mosaicked), `FeatureCollection`,
#'   `Feature` or `Geometry`.
#' @param vis Named list of visualization parameters. For images: `bands`
#'   (one or three band names), `min`, `max`, `gain`, `bias`, `gamma`,
#'   `palette` (R colors or hex codes, for one-band images), `opacity` and
#'   `force_rgb_output`. For features: `color`, `point_radius` and
#'   `stroke_width`. Names can also be given in camelCase.
#'
#' @returns A string with the tile URL template.
#' @family mapping
#' @export
#' @examplesIf gee_is_initialized()
#' gee_image("USGS/SRTMGL1_003") |>
#'   gee_tile_url(vis = list(min = 0, max = 3000, palette = c("white", "brown")))
gee_tile_url <- function(x, vis = list()) {
  assert_gee(x)
  if (!is.list(vis) || (length(vis) > 0 && is.null(names(vis)))) {
    cli::cli_abort("{.arg vis} must be a named list.", call = NULL)
  }
  img <- visualize_for_map(x, vis)
  body <- list(expression = gee_encode(img), fileFormat = "AUTO_JPEG_PNG")
  res <- gee_request("maps", body = body, query = list(fields = "name")) |>
    gee_perform_json()
  sprintf("%s/v1/%s/tiles/{z}/{x}/{y}", gee_base_url(), res$name)
}

#' Add an Earth Engine layer to a mapgl map
#'
#' @param map A map created with [mapgl::maplibre()] or [mapgl::mapboxgl()],
#'   or a proxy in Shiny.
#' @inheritParams gee_tile_url
#' @param name Layer id (shown in layer controls). Generated when `NULL`.
#' @param opacity Layer opacity, between 0 and 1.
#' @param visible Logical. Is the layer visible initially?
#' @param before_id Optional id of an existing layer to insert the new layer
#'   below.
#' @param fit Logical. Zoom the map to the bounds of `x`? The bounds are
#'   computed on the server (one extra request).
#'
#' @returns The map, with the layer added.
#' @family mapping
#' @export
#' @examplesIf gee_is_initialized() && rlang::is_installed("mapgl")
#' dem <- gee_image("USGS/SRTMGL1_003")
#' mapgl::maplibre() |>
#'   gee_add_layer(dem, vis = list(min = 0, max = 3000), name = "dem")
#'
#' # Any mapgl map, e.g. Mapbox (needs a Mapbox access token)
#' if (nzchar(Sys.getenv("MAPBOX_PUBLIC_TOKEN"))) {
#'   mapgl::mapboxgl(style = mapgl::mapbox_style("satellite")) |>
#'     gee_add_layer(dem, vis = list(min = 0, max = 3000), fit = TRUE)
#' }
gee_add_layer <- function(map, x, vis = list(), name = NULL, opacity = 1, visible = TRUE,
                          before_id = NULL, fit = FALSE) {
  rlang::check_installed("mapgl", reason = "to make maps.")
  assert_string(name, null_ok = TRUE)
  assert_number(opacity)
  assert_flag(visible)
  assert_flag(fit)
  url <- gee_tile_url(x, vis)
  id <- name %||% next_layer_id()
  source_id <- paste0(id, "-source")
  map <- map |>
    mapgl::add_raster_source(
      id = source_id,
      tiles = url,
      tileSize = 256,
      attribution = "Google Earth Engine"
    ) |>
    mapgl::add_raster_layer(
      id = id,
      source = source_id,
      raster_opacity = opacity,
      visibility = if (visible) "visible" else "none",
      before_id = before_id
    )
  if (fit) map <- fit_map(map, x, center = TRUE)
  map
}

#' Map Earth Engine objects with mapgl
#'
#' Creates a [mapgl::maplibre()] or [mapgl::mapboxgl()] map, adds `x` as a
#' layer and zooms to it. More layers can be added with [gee_add_layer()] and
#' any mapgl function.
#'
#' @inheritParams gee_add_layer
#' @param x Optional Earth Engine object to add (see [gee_tile_url()]).
#' @param center Zoom to `x`? `TRUE` computes the bounds of `x` on the server
#'   (one extra request); `FALSE` shows the whole world. Can also be an sf
#'   object or bbox, or a bounding box `c(xmin, ymin, xmax, ymax)` (or terra
#'   `SpatExtent`) in degrees, to zoom to.
#' @param style Map style passed to [mapgl::maplibre()] or
#'   [mapgl::mapboxgl()], e.g. `mapgl::carto_style("positron")` or
#'   `mapgl::mapbox_style("satellite")`. Defaults to mapgl's default style.
#' @param engine Map library: `"maplibre"` (MapLibre GL, no account needed)
#'   or `"mapbox"` (Mapbox GL JS, needs a Mapbox access token in the
#'   `MAPBOX_PUBLIC_TOKEN` environment variable or the `access_token`
#'   argument).
#' @param ... Further arguments passed to [mapgl::maplibre()] or
#'   [mapgl::mapboxgl()].
#'
#' @returns A mapgl map (htmlwidget).
#' @family mapping
#' @export
#' @examplesIf gee_is_initialized() && rlang::is_installed("mapgl")
#' dem <- gee_image("USGS/SRTMGL1_003")
#' gee_map(dem, vis = list(min = 0, max = 3000, palette = c("darkgreen", "khaki", "brown")))
#'
#' if (nzchar(Sys.getenv("MAPBOX_PUBLIC_TOKEN"))) {
#'   gee_map(dem, vis = list(min = 0, max = 3000), engine = "mapbox")
#' }
gee_map <- function(x = NULL, vis = list(), name = NULL, center = TRUE, style = NULL,
                    engine = c("maplibre", "mapbox"), ...) {
  rlang::check_installed("mapgl", reason = "to make maps.")
  engine <- rlang::arg_match(engine)
  create <- switch(engine, maplibre = mapgl::maplibre, mapbox = mapgl::mapboxgl)
  m <- if (is.null(style)) create(...) else create(style = style, ...)
  if (!is.null(x)) {
    m <- gee_add_layer(m, x, vis = vis, name = name)
  }
  fit_map(m, x, center)
}

#' Zoom a mapgl map to an Earth Engine object, a spatial object or a bbox
#'
#' `center`: `TRUE` (bounds of `x`, computed on the server), `FALSE`/`NULL`
#' (map unchanged), a bounding box `c(xmin, ymin, xmax, ymax)` or a terra
#' `SpatExtent` in degrees, or an sf object or bbox (any CRS).
#' @keywords internal
#' @noRd
fit_map <- function(map, x = NULL, center = TRUE, call = rlang::caller_env()) {
  if (is.null(center) || isFALSE(center)) return(map)
  bbox <- if (isTRUE(center)) {
    if (is.null(x)) return(map)
    gee_bounds(x)
  } else if (inherits(center, c("sf", "sfc", "sfg", "bbox"))) {
    # Before the numeric case: an sf bbox is also a numeric vector of length 4.
    rlang::check_installed("sf", reason = "to zoom to spatial objects.")
    sfc <- sf::st_as_sfc(sf::st_bbox(center))
    if (!is.na(sf::st_crs(sfc))) sfc <- sf::st_transform(sfc, 4326)
    as.numeric(sf::st_bbox(sfc))
  } else if (inherits(center, "SpatExtent")) {
    as_bbox(center)$bbox
  } else if (is.numeric(center) && length(center) == 4 && !anyNA(center)) {
    as.numeric(center)
  } else {
    cli::cli_abort(
      "{.arg center} must be {.code TRUE}, {.code FALSE}, a bounding box {.code c(xmin, ymin, xmax, ymax)} or a spatial object.",
      call = call
    )
  }
  bbox[2] <- max(bbox[2], -85)
  bbox[4] <- min(bbox[4], 85)
  mapgl::fit_bounds(map, bbox)
}

#' Image to send to maps.create, with visualization parameters applied
#' @keywords internal
#' @noRd
visualize_for_map <- function(x, vis, call = rlang::caller_env()) {
  names(vis) <- vapply(names(vis), function(n) {
    camel <- to_camel(n)
    if (n %in% c(.vis_image_params, .vis_feature_params)) n else camel
  }, character(1), USE.NAMES = FALSE)

  if (gee_is(x, c("FeatureCollection", "Feature", "Geometry"))) {
    unknown <- setdiff(names(vis), .vis_feature_params)
    if (length(unknown) > 0) {
      cli::cli_abort(
        "Unknown visualization parameter{?s} for features: {.arg {unknown}}.",
        call = call
      )
    }
    fc <- gee_feature_collection(x)
    return(gee_invoke(
      "Collection.draw",
      collection = fc,
      color = hex_colors(vis$color %||% "000000"),
      pointRadius = vis$pointRadius,
      strokeWidth = vis$strokeWidth
    ))
  }
  if (gee_is(x, "ImageCollection")) {
    x <- gee_invoke("ImageCollection.mosaic", collection = x)
  }
  if (!gee_is(x, "Image")) {
    cli::cli_abort("Cannot map {.cls {gee_type(x)}} objects.", call = call)
  }
  unknown <- setdiff(names(vis), .vis_image_params)
  if (length(unknown) > 0) {
    cli::cli_abort("Unknown visualization parameter{?s}: {.arg {unknown}}.", call = call)
  }
  if (length(vis) == 0) return(x)
  if (!is.null(vis$palette)) vis$palette <- hex_colors(vis$palette)
  if (!is.null(vis$bands)) vis$bands <- as.list(vis$bands)
  gee_invoke_list("Image.visualize", c(list(image = x), vis))
}

#' R colors or hex codes to hex codes without "#" (as Earth Engine expects)
#' @keywords internal
#' @noRd
hex_colors <- function(x) {
  x <- as.character(x)
  is_hex <- grepl("^#?([0-9A-Fa-f]{6}|[0-9A-Fa-f]{3})$", x)
  out <- sub("^#", "", x)
  if (any(!is_hex)) {
    rgb <- grDevices::col2rgb(x[!is_hex])
    out[!is_hex] <- sprintf("%02x%02x%02x", rgb[1, ], rgb[2, ], rgb[3, ])
  }
  if (length(out) == 1) out else as.list(out)
}

#' @keywords internal
#' @noRd
next_layer_id <- function() {
  n <- (.gee_env$layer_counter %||% 0L) + 1L
  .gee_env$layer_counter <- n
  paste0("gee-layer-", n)
}
