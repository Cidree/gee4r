# -----------------------------------------------------------------------------
# Interactive maps (maps.create -> XYZ tiles -> mapgl)
# -----------------------------------------------------------------------------

.vis_image_params <- c(
  "bands", "gain", "bias", "min", "max", "gamma", "opacity", "palette", "forceRgbOutput",
  "classes"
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
#'   For images, `stretch = "percentile"` sets `min` and `max` to the 2nd and
#'   98th percentiles of the pixels in `region` (one extra request). All the
#'   bands share the same range.
#'
#'   For images with classes, such as land cover, `classes` is a data frame
#'   with the columns `value`, `color` and, optionally, `label` (used in
#'   legends). It replaces `palette`, `min` and `max`. Pixels with other values
#'   are transparent.
#' @param region Area used by `stretch`: a bounding box
#'   `c(xmin, ymin, xmax, ymax)` in degrees, an sf or terra object, or an
#'   Earth Engine geometry. Defaults to the bounds of `x`.
#'
#' @returns A string with the tile URL template.
#' @family mapping
#' @export
#' @examplesIf gee_is_initialized()
#' gee_image("USGS/SRTMGL1_003") |>
#'   gee_tile_url(vis = list(min = 0, max = 3000, palette = c("white", "brown")))
gee_tile_url <- function(x, vis = list(), region = NULL) {
  assert_gee(x)
  if (!is.list(vis) || (length(vis) > 0 && is.null(names(vis)))) {
    cli::cli_abort("{.arg vis} must be a named list.", call = NULL)
  }
  vis <- stretch_vis(list(x), vis, region)
  create_tiles(visualize_for_map(x, vis))
}

#' Create an Earth Engine map and return its tile URL template
#' @param img Image to draw, already visualized.
#' @keywords internal
#' @noRd
create_tiles <- function(img, format = "AUTO_JPEG_PNG") {
  body <- list(expression = gee_encode(img), fileFormat = format)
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
#' @param legend Logical. Add a legend built from `vis`? Only for images drawn
#'   with `classes`, or with a `palette`, and `min` and `max` (or `stretch`).
#'   Its title is `name`, or the band when there is no name.
#'
#' @returns The map, with the layer added.
#' @family mapping
#' @export
#' @examplesIf gee_is_initialized() && rlang::is_installed("mapgl")
#' dem <- gee_image("USGS/SRTMGL1_003")
#' mapgl::maplibre() |>
#'   gee_add_layer(dem, vis = list(min = 0, max = 3000), name = "dem")
#'
#' # Range computed from the pixels in an area, and a legend
#' mapgl::maplibre(bounds = c(-4.5, 40, -3, 41)) |>
#'   gee_add_layer(
#'     dem,
#'     vis = list(stretch = "percentile", palette = c("darkgreen", "khaki", "brown")),
#'     region = c(-4.5, 40, -3, 41),
#'     name = "Elevation (m)",
#'     legend = TRUE
#'   )
#'
#' # Classes, with their colors and labels
#' forest <- data.frame(
#'   value = c(10, 95), color = c("darkgreen", "turquoise"), label = c("Trees", "Mangroves")
#' )
#' mapgl::maplibre(bounds = c(-4.5, 40, -3, 41)) |>
#'   gee_add_layer(
#'     gee_image("ESA/WorldCover/v200/2021"),
#'     vis = list(classes = forest),
#'     name = "Forest",
#'     legend = TRUE
#'   )
#'
#' # Any mapgl map, e.g. Mapbox (needs a Mapbox access token)
#' if (nzchar(Sys.getenv("MAPBOX_PUBLIC_TOKEN"))) {
#'   mapgl::mapboxgl(style = mapgl::mapbox_style("satellite")) |>
#'     gee_add_layer(dem, vis = list(min = 0, max = 3000), fit = TRUE)
#' }
gee_add_layer <- function(map, x, vis = list(), name = NULL, opacity = 1, visible = TRUE,
                          before_id = NULL, fit = FALSE, legend = FALSE, region = NULL) {
  rlang::check_installed("mapgl", reason = "to make maps.")
  assert_string(name, null_ok = TRUE)
  assert_number(opacity)
  assert_flag(visible)
  assert_flag(fit)
  assert_flag(legend)
  assert_vis(vis)
  bbox <- if (fit) gee_bounds(x)
  vis <- stretch_vis(list(x), vis, region %||% bbox)
  if (legend) check_legend_vis(x, vis)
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
  if (legend) map <- add_vis_legend(map, vis, title = name %||% vis$bands %||% id, layer_id = id)
  fit_map(map, bbox)
}

#' Add 3D terrain from an Earth Engine elevation model
#'
#' Raises the surface of a mapgl map with the elevations of an Earth Engine
#' image, so that all the layers of the map are draped over it. Tilt the map
#' with the `pitch` argument of [gee_map()], or with the right mouse button.
#'
#' The elevations are encoded by Earth Engine as colors, in steps of 0.1 m,
#' and read by the browser as the map moves. As with any other layer, these
#' tiles are billed to your project (see [gee_tile_url()]).
#'
#' A map has only one terrain: a second call replaces the first one.
#'
#' @param map A map created with [gee_map()], [mapgl::maplibre()] or
#'   [mapgl::mapboxgl()]. Shiny proxies are not supported.
#' @param x An `Image`, or an `ImageCollection` (mosaicked), with elevations in
#'   meters in its first band. Pixels without data are drawn at 0 m.
#' @param exaggeration Vertical exaggeration: 1 is the real scale.
#'
#' @returns The map, with the terrain added.
#' @family mapping
#' @export
#' @examplesIf gee_is_initialized() && rlang::is_installed("mapgl")
#' dem <- gee_image("USGS/SRTMGL1_003")
#' gee_map(
#'   dem,
#'   vis = list(min = 500, max = 2500, palette = c("darkgreen", "khaki", "brown", "white")),
#'   center = c(-4.95, 43.1, -4.65, 43.3),
#'   pitch = 60
#' ) |>
#'   gee_add_terrain(dem, exaggeration = 1.5)
gee_add_terrain <- function(map, x, exaggeration = 1) {
  rlang::check_installed("mapgl", reason = "to make maps.")
  if (!inherits(map, c("maplibregl", "mapboxgl"))) {
    cli::cli_abort("{.arg map} must be a mapgl map, not {.obj_type_friendly {map}}.")
  }
  assert_gee(x, c("Image", "ImageCollection"))
  assert_number(exaggeration, positive = TRUE)
  # PNG: the compression of JPEG would change the encoded elevations.
  url <- create_tiles(encode_elevation(x), format = "PNG")
  # mapgl only passes the `url` of raster-dem sources to the browser, not
  # `tiles`, so the tiles are described by an inline TileJSON.
  tilejson <- sprintf('{"tilejson":"2.2.0","tiles":["%s"]}', url)
  id <- paste0(next_layer_id(), "-terrain")
  map |>
    mapgl::add_raster_dem_source(
      id = id,
      url = paste0("data:application/json,", utils::URLencode(tilejson, reserved = TRUE)),
      tileSize = 256,
      # shortcut: about 10 m per pixel, add an argument if finer models need more.
      maxzoom = 14
    ) |>
    mapgl::set_terrain(id, exaggeration = exaggeration)
}

#' Elevations as colors, in the Terrain-RGB encoding that web maps read
#'
#' `elevation = -10000 + (R * 256^2 + G * 256 + B) * 0.1`
#' @keywords internal
#' @noRd
encode_elevation <- function(x) {
  if (gee_is(x, "ImageCollection")) x <- gee_invoke("ImageCollection.mosaic", collection = x)
  value <- x$select(0)$unmask(0)$add(10000)$multiply(10)$round()$max(0)$toInt()
  value$rightShift(16)$
    addBands(value$rightShift(8)$bitwiseAnd(255))$
    addBands(value$bitwiseAnd(255))$
    toUint8()$
    rename(c("r", "g", "b"))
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
#'   `SpatExtent`) in degrees, to zoom to. It is also the area used by
#'   `stretch` (see `vis`).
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
                    engine = c("maplibre", "mapbox"), legend = FALSE, ...) {
  rlang::check_installed("mapgl", reason = "to make maps.")
  engine <- rlang::arg_match(engine)
  create <- switch(engine, maplibre = mapgl::maplibre, mapbox = mapgl::mapboxgl)
  m <- if (is.null(style)) create(...) else create(style = style, ...)
  bbox <- center_bbox(x, center)
  if (!is.null(x)) {
    m <- gee_add_layer(m, x, vis = vis, name = name, legend = legend, region = bbox)
  }
  fit_map(m, bbox)
}

#' Map the images of a collection one at a time
#'
#' Creates a map with one layer per image of a collection, and a control to
#' choose which one is shown. [gee_map()] draws a mosaic of the collection
#' instead.
#'
#' Layers are named by the date of the image (`system:time_start`, in UTC),
#' followed by its id (`system:index`) when several images have the same date,
#' or by the id only when there is no date. The images keep the order of the
#' collection, and the first one is visible at the start.
#'
#' With `vis = list(stretch = "percentile")`, all the images share one range,
#' which covers the 2nd to 98th percentiles of each of them, so their colors
#' can be compared. Mask the clouds first: they widen the range.
#'
#' @inheritParams gee_map
#' @param x An `ImageCollection`.
#' @param max_images Maximum number of images to map. Each image needs one
#'   request. If the collection has more, only the first ones are mapped, with
#'   a warning.
#' @param legend Logical. Add a legend built from `vis`, shared by all the
#'   images? It needs `classes`, or a `palette`, and `min` and `max` (or
#'   `stretch`).
#'
#' @returns A mapgl map (htmlwidget).
#' @family mapping
#' @export
#' @examplesIf gee_is_initialized() && rlang::is_installed("mapgl", version = "0.5.2")
#' gee_image_collection("MODIS/061/MOD13Q1") |>
#'   gee_collection_filter_date("2024-01-01", "2024-06-01") |>
#'   gee_image_collection_select("NDVI") |>
#'   gee_map_collection(
#'     vis = list(min = 0, max = 9000, palette = c("white", "darkgreen")),
#'     center = c(-10, 36, 4, 44),
#'     legend = TRUE
#'   )
gee_map_collection <- function(x, vis = list(), center = TRUE, max_images = 20, style = NULL,
                               engine = c("maplibre", "mapbox"), legend = FALSE, ...) {
  # Layers controls that show one layer at a time were added in mapgl 0.5.2.
  rlang::check_installed("mapgl", version = "0.5.2", reason = "to map collections.")
  assert_gee(x, "ImageCollection")
  assert_vis(vis)
  assert_number(max_images, positive = TRUE)
  assert_flag(legend)
  engine <- rlang::arg_match(engine)

  images <- collection_images(gee_collection_limit(x, max_images + 1))
  if (length(images) > max_images) {
    cli::cli_warn(c(
      "The collection has more than {max_images} image{?s}: only the first {max_images} {?is/are} mapped.",
      "i" = "Filter the collection or increase {.arg max_images}."
    ))
    images <- images[seq_len(max_images)]
  }
  layers <- collection_layer_names(images)
  images <- lapply(images, `[[`, "image")

  bbox <- center_bbox(x, center)
  vis <- stretch_vis(images, vis, region = bbox)
  if (legend) check_legend_vis(images[[1]], vis)

  m <- gee_map(center = FALSE, style = style, engine = engine, ...)
  for (i in seq_along(images)) {
    m <- gee_add_layer(m, images[[i]], vis = vis, name = layers[i], visible = i == 1)
  }
  m <- mapgl::add_layers_control(m, layers = layers, mode = "single")
  if (legend) m <- add_vis_legend(m, vis, title = vis$bands %||% "Value")
  fit_map(m, bbox)
}

#' Unique layer names for the images of a collection: date, or date and id
#' @param images Output of `collection_images()`.
#' @keywords internal
#' @noRd
collection_layer_names <- function(images) {
  ids <- vapply(images, `[[`, "", "id")
  dates <- vapply(images, function(im) {
    if (is.null(im$date)) return(NA_character_)
    format(as.POSIXct(im$date / 1000, origin = "1970-01-01", tz = "UTC"), "%Y-%m-%d")
  }, "")
  repeated <- dates %in% dates[duplicated(dates)]
  ifelse(is.na(dates), ids, ifelse(repeated, paste0(dates, " (", ids, ")"), dates))
}

#' Bounding box to zoom to, in degrees
#'
#' `center`: `TRUE` (bounds of `x`, computed on the server), `FALSE`/`NULL`
#' (no box), a bounding box `c(xmin, ymin, xmax, ymax)` or a terra
#' `SpatExtent` in degrees, or an sf object or bbox (any CRS).
#' @returns `c(xmin, ymin, xmax, ymax)` or `NULL`.
#' @keywords internal
#' @noRd
center_bbox <- function(x = NULL, center = TRUE, call = rlang::caller_env()) {
  if (is.null(center) || isFALSE(center)) return(NULL)
  if (isTRUE(center)) {
    if (!is.null(x)) gee_bounds(x)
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
}

#' Zoom a mapgl map to a bounding box in degrees (`NULL`: map unchanged)
#' @keywords internal
#' @noRd
fit_map <- function(map, bbox) {
  if (is.null(bbox)) return(map)
  bbox[2] <- max(bbox[2], -85)
  bbox[4] <- min(bbox[4], 85)
  # Zooming resets the view of tilted or rotated maps unless it is repeated.
  view <- map$x[intersect(c("pitch", "bearing"), names(map$x))]
  do.call(mapgl::fit_bounds, c(list(map, bbox), view))
}

#' Replace `stretch` in `vis` by the `min` and `max` computed on the server
#'
#' The range goes from the lowest 2nd percentile to the highest 98th percentile
#' of the bands of all `images`: one range keeps the color balance of RGB
#' images and makes images comparable.
#' @param images List of images or collections (mosaicked).
#' @param region Area to read, or `NULL` for the bounds of the first image.
#' @keywords internal
#' @noRd
stretch_vis <- function(images, vis, region = NULL, call = rlang::caller_env()) {
  if (is.null(vis$stretch) || !gee_is(images[[1]], c("Image", "ImageCollection"))) return(vis)
  if (!identical(vis$stretch, "percentile")) {
    cli::cli_abort("{.field stretch} must be {.val percentile}.", call = call)
  }
  clash <- intersect(names(vis), c("min", "max", "gain", "bias", "classes"))
  if (length(clash) > 0) {
    cli::cli_abort("Use either {.field stretch} or {.field {clash}} in {.arg vis}, not both.", call = call)
  }
  bbox <- if (is.null(region)) gee_bounds(images[[1]]) else resolve_region(region, "EPSG:4326", call = call)$bbox
  # About 500 pixels on the longest side are enough for percentiles.
  width <- (bbox[3] - bbox[1]) * cos(mean(bbox[c(2, 4)]) * pi / 180)
  scale <- max(width, bbox[4] - bbox[2]) * 111320 / 500
  geometry <- geometry_from_bbox(bbox)
  stats <- lapply(images, function(img) {
    if (gee_is(img, "ImageCollection")) img <- gee_invoke("ImageCollection.mosaic", collection = img)
    if (!is.null(vis$bands)) img <- gee_image_select(img, vis$bands)
    gee_image_reduce_region(
      img, gee_reducer_percentile(c(2, 98)), geometry,
      scale = scale, best_effort = TRUE
    )
  })
  values <- unlist(unclass(gee_get_info(gee_list(stats), simplify = FALSE)))
  if (is.null(vis$bands) && length(unique(names(values))) > 2) {
    cli::cli_abort("{.field stretch} needs {.field bands} in {.arg vis} for images with several bands.", call = call)
  }
  if (length(values) == 0 || min(values) == max(values)) {
    cli::cli_abort(c(
      "Cannot compute the {.field stretch}: the image has no data or a single value in the area.",
      "i" = "Use another area, or set {.field min} and {.field max}."
    ), call = call)
  }
  vis$stretch <- NULL
  vis$min <- min(values)
  vis$max <- max(values)
  vis
}

#' A legend needs an image drawn with classes, or a palette over a known range
#' @keywords internal
#' @noRd
check_legend_vis <- function(x, vis, call = rlang::caller_env()) {
  has_range <- length(vis$min) == 1 && length(vis$max) == 1
  has_colors <- !is.null(vis$classes) || (!is.null(vis$palette) && has_range)
  if (!gee_is(x, c("Image", "ImageCollection")) || !has_colors) {
    cli::cli_abort(
      "{.code legend = TRUE} needs an image and {.arg vis} with {.field classes}, or with {.field palette}, {.field min} and {.field max}.",
      call = call
    )
  }
}

#' Add a legend with the classes, or the palette and range, of `vis`
#' @param layer_id Layer that shows and hides the legend, if any.
#' @keywords internal
#' @noRd
add_vis_legend <- function(map, vis, title, layer_id = NULL) {
  if (!is.null(vis$classes)) {
    labels <- as.character(vis$classes[["label"]] %||% vis$classes$value)
    # mapgl writes the labels as HTML, and some have "<" (e.g. "Cover <10%").
    labels <- gsub("&", "&amp;", labels, fixed = TRUE)
    labels <- gsub("<", "&lt;", labels, fixed = TRUE)
    return(mapgl::add_categorical_legend(
      map,
      legend_title = title,
      values = labels,
      colors = paste0("#", unlist(hex_colors(vis$classes$color))),
      position = "bottom-left",
      layer_id = layer_id,
      add = TRUE
    ))
  }
  colors <- paste0("#", unlist(hex_colors(vis$palette)))
  mapgl::add_continuous_legend(
    map,
    legend_title = title,
    # As text: mapgl shortens numbers (e.g. 1675 to "1.7K").
    values = vapply(c(vis$min, vis$max), format, "", digits = 4, scientific = FALSE),
    colors = if (length(colors) == 1) rep(colors, 2) else colors,
    # The layers control goes to the top left by default.
    position = "bottom-left",
    layer_id = layer_id,
    add = TRUE
  )
}

#' Check the `classes` of `vis`
#' @keywords internal
#' @noRd
assert_classes <- function(vis, call = rlang::caller_env()) {
  classes <- vis$classes
  if (!is.data.frame(classes) || nrow(classes) == 0 || !all(c("value", "color") %in% names(classes))) {
    cli::cli_abort(
      "{.field classes} must be a data frame with the columns {.field value} and {.field color}.",
      call = call
    )
  }
  if (!is.numeric(classes$value) || anyNA(classes$value) || anyDuplicated(classes$value) > 0) {
    cli::cli_abort("The {.field value} of {.field classes} must be unique numbers.", call = call)
  }
  if (anyNA(classes$color)) {
    cli::cli_abort("The {.field color} of {.field classes} cannot be missing.", call = call)
  }
  clash <- intersect(names(vis), c("min", "max", "gain", "bias", "gamma", "palette"))
  if (length(clash) > 0) {
    cli::cli_abort("Use either {.field classes} or {.field {clash}} in {.arg vis}, not both.", call = call)
  }
  if (length(vis$bands) > 1) {
    cli::cli_abort("{.field classes} needs only one band in {.field bands}.", call = call)
  }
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
  if (!is.null(vis$classes)) {
    assert_classes(vis, call = call)
    # Class values can have gaps: number them so that each one gets its color.
    n <- nrow(vis$classes)
    x <- gee_image_remap(
      x, as.list(vis$classes$value), as.list(seq_len(n) - 1),
      band_name = vis$bands
    )
    vis$palette <- vis$classes$color
    vis$min <- 0
    vis$max <- max(n - 1, 1)
    vis$bands <- vis$classes <- NULL
  }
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
