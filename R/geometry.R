# -----------------------------------------------------------------------------
# Geometries: sf / terra / GeoJSON -> Earth Engine geometry constructors
# -----------------------------------------------------------------------------

#' Create an Earth Engine geometry
#'
#' Converts spatial objects to an Earth Engine `Geometry`. Supported inputs:
#'
#' - `sf`, `sfc` and `sfg` objects (several geometries are combined with
#'   [sf::st_combine()]);
#' - `duckspatial_df` objects (collected to sf first);
#' - bounding boxes: `sf::st_bbox()` objects, `terra::SpatExtent`, and
#'   numeric vectors `c(xmin, ymin, xmax, ymax)` (longitude/latitude);
#' - GeoJSON geometries, as an R list or a JSON string;
#' - Earth Engine objects, which are cast to `Geometry`.
#'
#' Geometries in longitude/latitude (EPSG:4326) are sent as they are and use
#' Earth Engine's default geodesic edges. Geometries in other coordinate
#' reference systems keep their CRS (sent as `crs`) and use planar edges.
#' Bounding boxes are always planar rectangles.
#'
#' @param x Object to convert.
#' @param proj Optional projection (e.g. `"EPSG:3857"`) of the coordinates.
#' @param geodesic Optional logical. Should edges be geodesic (`TRUE`) or
#'   straight in the projection (`FALSE`)?
#' @param even_odd Optional logical. Interpret polygon interiors with the
#'   even/odd rule (`TRUE`) or the left-inside rule (`FALSE`)?
#'
#' @returns A lazy Earth Engine `Geometry`.
#' @family constructors
#' @export
#' @examples
#' gee_geometry(c(-4, 40, -3, 41))
#' gee_geometry(list(type = "Point", coordinates = c(-3.7, 40.4)))
gee_geometry <- function(x, proj = NULL, geodesic = NULL, even_odd = NULL) {
  assert_string(proj, null_ok = TRUE)
  assert_flag(geodesic, null_ok = TRUE)
  assert_flag(even_odd, null_ok = TRUE)
  has_options <- !is.null(proj) || !is.null(geodesic) || !is.null(even_odd)

  if (is_gee(x)) {
    if (has_options) {
      cli::cli_abort(
        "Setting {.arg proj}, {.arg geodesic} or {.arg even_odd} on a computed geometry is not supported.",
        call = NULL
      )
    }
    return(if (gee_is(x, "Geometry")) x else gee_cast(x, "Geometry"))
  }
  if (is_bbox_like(x)) {
    return(geometry_from_bbox(x, proj = proj))
  }
  if (inherits(x, "duckspatial_df")) {
    rlang::check_installed("duckspatial")
    x <- duckspatial::ddbs_collect(x, as = "sf")
  }
  if (inherits(x, "SpatVector")) {
    rlang::check_installed("sf")
    x <- sf::st_as_sf(x)
  }
  if (inherits(x, c("sf", "sfc", "sfg"))) {
    return(geometry_from_sf(x, geodesic = geodesic, even_odd = even_odd))
  }
  if (is.character(x) && length(x) == 1) {
    x <- jsonlite::parse_json(x, simplifyVector = FALSE)
  }
  if (is.list(x) && !is.null(x$type)) {
    return(geometry_from_geojson(x, proj = proj, geodesic = geodesic, even_odd = even_odd))
  }
  cli::cli_abort("Cannot convert {.obj_type_friendly {x}} to an Earth Engine geometry.", call = NULL)
}

#' Is `x` a spatial object that gee4r can convert?
#' @keywords internal
#' @noRd
is_spatial <- function(x) {
  inherits(x, c("sf", "sfc", "sfg", "bbox", "SpatExtent", "SpatVector", "duckspatial_df"))
}

#' @keywords internal
#' @noRd
is_bbox_like <- function(x) {
  inherits(x, c("bbox", "SpatExtent")) ||
    (is.numeric(x) && length(x) == 4 && !is.list(x) && !inherits(x, "sfg"))
}

#' Bounding box as `c(xmin, ymin, xmax, ymax)` plus its CRS (or `NA`)
#' @keywords internal
#' @noRd
as_bbox <- function(x) {
  if (inherits(x, "SpatExtent")) {
    v <- as.vector(x)
    return(list(bbox = unname(c(v[1], v[3], v[2], v[4])), crs = NA_character_))
  }
  if (inherits(x, "bbox")) {
    crs <- attr(x, "crs")
    epsg <- if (is.null(crs)) NA else crs$epsg
    crs <- if (is.null(epsg) || is.na(epsg)) {
      if (!is.null(attr(x, "crs")) && !is.na(attr(x, "crs")$wkt %||% NA)) "wkt" else NA_character_
    } else {
      paste0("EPSG:", epsg)
    }
    return(list(bbox = unname(as.numeric(x)), crs = crs, sf_crs = attr(x, "crs")))
  }
  list(bbox = unname(as.numeric(x)), crs = NA_character_)
}

#' Planar rectangle from a bounding box
#' @keywords internal
#' @noRd
geometry_from_bbox <- function(x, proj = NULL) {
  bb <- as_bbox(x)
  crs <- proj %||% bb$crs
  if (identical(crs, "wkt")) {
    # A CRS without EPSG code: reproject the box to lon/lat.
    rlang::check_installed("sf")
    poly <- sf::st_transform(sf::st_as_sfc(x), 4326)
    bb <- list(bbox = unname(as.numeric(sf::st_bbox(poly))), crs = "EPSG:4326")
    crs <- "EPSG:4326"
  }
  b <- bb$bbox
  if (anyNA(b) || b[1] > b[3] || b[2] > b[4]) {
    cli::cli_abort("Invalid bounding box {.val {b}}.", call = NULL)
  }
  coords <- list(list(c(b[1], b[4]), c(b[1], b[2]), c(b[3], b[2]), c(b[3], b[4])))
  crs_arg <- if (is.na(crs) || identical(crs, "EPSG:4326")) NULL else crs
  gee_invoke(
    "GeometryConstructors.Polygon",
    coordinates = coords,
    crs = crs_arg,
    geodesic = FALSE
  )
}

#' Geometry from an sf/sfc/sfg object
#' @keywords internal
#' @noRd
geometry_from_sf <- function(x, geodesic = NULL, even_odd = NULL) {
  rlang::check_installed("sf")
  if (inherits(x, "sfg")) {
    x <- sf::st_sfc(x, crs = 4326)
  }
  x <- sf::st_geometry(x)
  if (length(x) == 0) {
    cli::cli_abort("Cannot create a geometry from an empty object.", call = NULL)
  }
  info <- sf_target_crs(x)
  x <- info$x
  if (length(x) > 1) x <- sf::st_combine(x)
  g <- x[[1]]
  if (sf::st_is_empty(g)) {
    cli::cli_abort("Cannot create a geometry from an empty geometry.", call = NULL)
  }
  geojson <- sfg_to_geojson(g)
  if (!is.null(info$crs)) {
    geodesic <- geodesic %||% FALSE
  }
  geometry_from_geojson(geojson, proj = info$crs, geodesic = geodesic, even_odd = even_odd)
}

#' CRS to send for an sfc: `NULL` for lon/lat, `"EPSG:x"` otherwise
#'
#' Objects without an EPSG code are reprojected to EPSG:4326.
#' @keywords internal
#' @noRd
sf_target_crs <- function(x) {
  crs <- sf::st_crs(x)
  if (is.na(crs)) {
    return(list(x = x, crs = NULL))
  }
  epsg <- crs$epsg
  if (!is.null(epsg) && !is.na(epsg)) {
    if (epsg == 4326) return(list(x = x, crs = NULL))
    return(list(x = x, crs = paste0("EPSG:", epsg)))
  }
  list(x = sf::st_transform(x, 4326), crs = NULL)
}

#' GeoJSON-like list (type + coordinates/geometries) from an sfg
#' @keywords internal
#' @noRd
sfg_to_geojson <- function(g) {
  m2l <- function(m) {
    m <- as.matrix(m)
    lapply(seq_len(nrow(m)), function(i) as.numeric(m[i, 1:2]))
  }
  type <- class(g)[2]
  switch(type,
    POINT = list(type = "Point", coordinates = as.numeric(unclass(g)[1:2])),
    MULTIPOINT = list(type = "MultiPoint", coordinates = m2l(unclass(g))),
    LINESTRING = list(type = "LineString", coordinates = m2l(unclass(g))),
    MULTILINESTRING = list(type = "MultiLineString", coordinates = lapply(unclass(g), m2l)),
    POLYGON = list(type = "Polygon", coordinates = lapply(unclass(g), m2l)),
    MULTIPOLYGON = list(
      type = "MultiPolygon",
      coordinates = lapply(unclass(g), function(p) lapply(p, m2l))
    ),
    GEOMETRYCOLLECTION = list(
      type = "GeometryCollection",
      geometries = lapply(unclass(g), sfg_to_geojson)
    ),
    cli::cli_abort("Unsupported geometry type {.val {type}}.", call = NULL)
  )
}

#' Geometry from a GeoJSON geometry (port of `ee.Geometry(geo_json)`)
#' @keywords internal
#' @noRd
geometry_from_geojson <- function(gj, proj = NULL, geodesic = NULL, even_odd = NULL) {
  type <- gj$type
  valid <- c(
    "Point", "MultiPoint", "LineString", "LinearRing", "MultiLineString",
    "Polygon", "MultiPolygon", "GeometryCollection"
  )
  if (!is.character(type) || !type %in% valid) {
    cli::cli_abort("Invalid GeoJSON geometry type {.val {type}}.", call = NULL)
  }
  if (is.null(proj) && !is.null(gj$crs)) {
    proj <- gj$crs$properties$name
  }
  if (is.null(geodesic) && !is.null(gj$geodesic)) geodesic <- isTRUE(gj$geodesic)
  if (is.null(even_odd) && !is.null(gj$evenOdd)) even_odd <- isTRUE(gj$evenOdd)

  args <- list()
  if (type == "GeometryCollection") {
    ctor <- "MultiGeometry"
    args$geometries <- lapply(gj$geometries, function(g) geometry_from_geojson(g))
  } else {
    ctor <- type
    args$coordinates <- gj$coordinates
  }
  args$crs <- proj
  args$geodesic <- geodesic
  args$evenOdd <- even_odd
  name <- paste0("GeometryConstructors.", ctor)
  # Some constructors (Point, MultiPoint) take no geodesic/evenOdd argument.
  accepted <- vapply(.gee_api$algorithms[[name]]$args, function(a) a$name, character(1))
  args <- args[names(args) %in% accepted]
  gee_invoke_list(name, args)
}

#' Constructors for Earth Engine geometries
#'
#' Client-side helpers equivalent to `ee.Geometry.Point()`,
#' `ee.Geometry.Polygon()`, ... in the JavaScript and Python clients.
#' Coordinates are longitude/latitude unless `proj` is given, and can be a
#' numeric vector (`c(x1, y1, x2, y2, ...)`), a two-column matrix, or nested
#' lists in GeoJSON layout.
#'
#' @param coords Coordinates (see Description).
#' @param proj Optional projection of the coordinates, e.g. `"EPSG:3857"`.
#' @param geodesic Optional logical. Geodesic (`TRUE`) or planar (`FALSE`)
#'   edges.
#' @param max_error Optional maximum error when reprojecting the geometry.
#' @param even_odd Optional logical. Even/odd rule for polygon interiors.
#' @param west,south,east,north Bounds of a longitude/latitude rectangle.
#'
#' @returns A lazy Earth Engine `Geometry`.
#' @name gee_geometry_constructors
#' @family constructors
#' @examples
#' gee_geometry_point(c(-3.7, 40.4))
#' gee_geometry_rectangle(c(-4, 40, -3, 41))
#' gee_geometry_polygon(rbind(c(0, 0), c(1, 0), c(1, 1), c(0, 0)))
NULL

#' @rdname gee_geometry_constructors
#' @export
gee_geometry_point <- function(coords, proj = NULL) {
  geometry_constructor("Point", 1, coords, proj = proj)
}

#' @rdname gee_geometry_constructors
#' @export
gee_geometry_multi_point <- function(coords, proj = NULL) {
  geometry_constructor("MultiPoint", 2, coords, proj = proj)
}

#' @rdname gee_geometry_constructors
#' @export
gee_geometry_line_string <- function(coords, proj = NULL, geodesic = NULL, max_error = NULL) {
  geometry_constructor("LineString", 2, coords, proj = proj, geodesic = geodesic, max_error = max_error)
}

#' @rdname gee_geometry_constructors
#' @export
gee_geometry_linear_ring <- function(coords, proj = NULL, geodesic = NULL, max_error = NULL) {
  geometry_constructor("LinearRing", 2, coords, proj = proj, geodesic = geodesic, max_error = max_error)
}

#' @rdname gee_geometry_constructors
#' @export
gee_geometry_multi_line_string <- function(coords, proj = NULL, geodesic = NULL, max_error = NULL) {
  geometry_constructor("MultiLineString", 3, coords, proj = proj, geodesic = geodesic, max_error = max_error)
}

#' @rdname gee_geometry_constructors
#' @export
gee_geometry_polygon <- function(coords, proj = NULL, geodesic = NULL, max_error = NULL, even_odd = NULL) {
  geometry_constructor(
    "Polygon", 3, coords,
    proj = proj, geodesic = geodesic, max_error = max_error, even_odd = even_odd
  )
}

#' @rdname gee_geometry_constructors
#' @export
gee_geometry_multi_polygon <- function(coords, proj = NULL, geodesic = NULL, max_error = NULL,
                                       even_odd = NULL) {
  geometry_constructor(
    "MultiPolygon", 4, coords,
    proj = proj, geodesic = geodesic, max_error = max_error, even_odd = even_odd
  )
}

#' @rdname gee_geometry_constructors
#' @export
gee_geometry_rectangle <- function(coords, proj = NULL, geodesic = NULL, even_odd = NULL) {
  geometry_constructor("Rectangle", 2, coords, proj = proj, geodesic = geodesic, even_odd = even_odd)
}

#' @rdname gee_geometry_constructors
#' @export
gee_geometry_bbox <- function(west, south, east, north) {
  for (v in list(west, south, east, north)) assert_number(v)
  south <- max(south, -90)
  north <- min(north, 90)
  if (east - west >= 360) {
    west <- -180
    east <- 180
  } else {
    canon <- function(lon) {
      lon <- lon %% 360
      if (lon > 180) lon - 360 else lon
    }
    west <- canon(west)
    east <- canon(east)
    if (east < west) east <- east + 360
  }
  geometry_from_geojson(
    list(
      type = "Polygon",
      coordinates = list(list(c(west, north), c(west, south), c(east, south), c(east, north)))
    ),
    geodesic = FALSE
  )
}

#' Shared logic of the geometry constructors (port of `Geometry._parseArgs`)
#' @keywords internal
#' @noRd
geometry_constructor <- function(type, depth, coords, proj = NULL, geodesic = NULL,
                                 max_error = NULL, even_odd = NULL) {
  assert_string(proj, null_ok = TRUE)
  assert_flag(geodesic, null_ok = TRUE)
  assert_flag(even_odd, null_ok = TRUE)
  server <- is_gee(coords) || !is.null(proj) || !is.null(geodesic) || !is.null(max_error)
  if (server) {
    args <- list(coordinates = if (is_gee(coords)) coords else fix_depth(coords, depth))
    args$crs <- proj
    args$geodesic <- geodesic
    if (type != "Rectangle") args$maxError <- max_error
    args$evenOdd <- even_odd
    return(gee_invoke_list(paste0("GeometryConstructors.", type), args))
  }
  coords <- fix_depth(coords, depth)
  if (is.null(even_odd) && type %in% c("Polygon", "Rectangle", "MultiPolygon")) {
    even_odd <- TRUE
  }
  if (type == "Rectangle") {
    if (length(coords) != 2) {
      cli::cli_abort("A rectangle needs two corners: {.code c(xmin, ymin, xmax, ymax)}.", call = NULL)
    }
    x1 <- coords[[1]][1]
    y1 <- coords[[1]][2]
    x2 <- coords[[2]][1]
    y2 <- coords[[2]][2]
    coords <- list(list(c(x1, y2), c(x1, y1), c(x2, y1), c(x2, y2)))
    type <- "Polygon"
  }
  geometry_from_geojson(list(type = type, coordinates = coords), even_odd = even_odd)
}

#' Normalize coordinates to GeoJSON nesting of a given depth
#'
#' Depth 1 is a position (`c(x, y)`), 2 a list of positions, 3 a list of
#' rings, 4 a list of polygons.
#' @keywords internal
#' @noRd
fix_depth <- function(coords, depth) {
  if (is.numeric(coords) && !is.matrix(coords)) {
    if (depth == 1) {
      if (length(coords) != 2) {
        cli::cli_abort("A point needs two coordinates, not {length(coords)}.", call = NULL)
      }
      return(as.numeric(coords))
    }
    if (length(coords) %% 2 != 0) {
      cli::cli_abort("Coordinates must come in (x, y) pairs.", call = NULL)
    }
    coords <- unname(split(as.numeric(coords), rep(seq_len(length(coords) / 2), each = 2)))
  } else {
    coords <- normalize_coords(coords)
  }
  current <- nesting_depth(coords)
  while (current < depth) {
    coords <- list(coords)
    current <- current + 1
  }
  if (current != depth) {
    cli::cli_abort("Invalid coordinates for this geometry type.", call = NULL)
  }
  coords
}

#' Matrices become lists of positions, recursively
#' @keywords internal
#' @noRd
normalize_coords <- function(x) {
  if (is.matrix(x)) {
    return(lapply(seq_len(nrow(x)), function(i) as.numeric(x[i, 1:2])))
  }
  if (is.list(x)) return(lapply(x, normalize_coords))
  as.numeric(x)
}

#' Nesting depth of coordinates (a position `c(x, y)` has depth 1)
#' @keywords internal
#' @noRd
nesting_depth <- function(x) {
  if (is.numeric(x)) return(1)
  if (is.list(x) && length(x) > 0) return(1 + nesting_depth(x[[1]]))
  1
}
