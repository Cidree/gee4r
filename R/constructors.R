# -----------------------------------------------------------------------------
# Constructors of the main Earth Engine types
#
# These mirror `ee.Image()`, `ee.ImageCollection()`, ... in the JavaScript and
# Python clients: they create objects from asset ids, constants or spatial
# data, and cast other Earth Engine objects (no server call is made).
# -----------------------------------------------------------------------------

#' Create an Earth Engine image
#'
#' @param x One of:
#'   - a string: the id of an image asset, e.g. `"USGS/SRTMGL1_003"`;
#'   - a number: a constant image;
#'   - a vector or list: one band per element, combined into one image;
#'   - an Earth Engine object: cast to `Image` (an `Array` becomes a
#'     constant array image);
#'   - `NULL`: an empty, fully transparent image.
#' @param version Optional asset version (only with an asset id).
#'
#' @returns A lazy Earth Engine `Image`.
#' @family constructors
#' @export
#' @examples
#' dem <- gee_image("USGS/SRTMGL1_003")
#' dem
#' gee_image(1)
gee_image <- function(x = NULL, version = NULL) {
  if (!is.null(version)) {
    assert_string(x)
    assert_number(version)
    return(gee_new("Image", node_invocation("Image.load", list(id = x, version = version))))
  }
  if (is.null(x)) {
    return(gee_new("Image", node_invocation(
      "Image.mask",
      list(image = gee_image(0), mask = gee_image(0))
    )))
  }
  if (is_gee(x)) {
    if (gee_is(x, "Image")) return(x)
    if (gee_is(x, "Array")) {
      return(gee_new("Image", node_invocation("Image.constant", list(value = x))))
    }
    return(gee_cast(x, "Image"))
  }
  if (is.atomic(x) && length(x) == 1 && !inherits(x, "AsIs")) {
    if (is.numeric(x) || is.logical(x)) {
      return(gee_new("Image", node_invocation("Image.constant", list(value = x))))
    }
    if (is.character(x)) {
      return(gee_new("Image", node_invocation("Image.load", list(id = x))))
    }
  }
  if ((is.atomic(x) || is.list(x)) && length(x) > 0) {
    images <- lapply(if (is.list(x)) x else as.list(x), gee_image)
    result <- images[[1]]
    for (img in images[-1]) {
      result <- gee_invoke("Image.addBands", dstImg = result, srcImg = img)
    }
    return(result)
  }
  cli::cli_abort("Cannot convert {.obj_type_friendly {x}} to an Earth Engine image.", call = NULL)
}

#' Create an Earth Engine image collection
#'
#' @param x One of:
#'   - a string: the id of an image collection, e.g.
#'     `"COPERNICUS/S2_SR_HARMONIZED"`;
#'   - a list of images (or values accepted by [gee_image()]);
#'   - a single image;
#'   - an Earth Engine object: cast to `ImageCollection`.
#'
#' @returns A lazy Earth Engine `ImageCollection`.
#' @family constructors
#' @export
#' @examples
#' gee_image_collection("COPERNICUS/S2_SR_HARMONIZED")
#' gee_image_collection(list(gee_image(1), gee_image(2)))
gee_image_collection <- function(x) {
  if (is_gee(x)) {
    if (gee_is(x, "ImageCollection")) return(x)
    if (gee_is(x, "Image")) {
      return(gee_new("ImageCollection", node_invocation("ImageCollection.fromImages", list(images = list(x)))))
    }
    if (gee_is(x, "List")) {
      return(gee_new("ImageCollection", node_invocation("ImageCollection.fromImages", list(images = x))))
    }
    return(gee_cast(x, "ImageCollection"))
  }
  if (is.character(x) && length(x) == 1) {
    return(gee_new("ImageCollection", node_invocation("ImageCollection.load", list(id = x))))
  }
  if (is.list(x) || (is.atomic(x) && length(x) > 1)) {
    images <- lapply(if (is.list(x)) x else as.list(x), gee_image)
    return(gee_new("ImageCollection", node_invocation("ImageCollection.fromImages", list(images = images))))
  }
  cli::cli_abort("Cannot convert {.obj_type_friendly {x}} to an Earth Engine image collection.", call = NULL)
}

#' Create an Earth Engine feature
#'
#' @param x A geometry: an Earth Engine `Geometry`, an `sf`/`sfc`/`sfg`
#'   object (only the first feature of an `sf` object is used, with its
#'   attributes as properties), a GeoJSON geometry or `NULL` (no geometry).
#'   An Earth Engine object that is not a geometry is cast to `Feature`.
#' @param properties Optional named list of properties.
#'
#' @returns A lazy Earth Engine `Feature`.
#' @family constructors
#' @export
#' @examples
#' gee_feature(gee_geometry_point(c(-3.7, 40.4)), list(name = "Madrid"))
gee_feature <- function(x = NULL, properties = NULL) {
  if (!is.null(properties) && (!is.list(properties) || is.null(names(properties)))) {
    if (!is_gee(properties)) {
      cli::cli_abort("{.arg properties} must be a named list.", call = NULL)
    }
  }
  if (is.null(x) || gee_is(x, "Geometry")) {
    return(gee_new("Feature", node_invocation("Feature", list(geometry = x, metadata = properties))))
  }
  if (is_gee(x)) {
    if (gee_is(x, "Feature") && is.null(properties)) return(x)
    if (is.null(properties)) return(gee_cast(x, "Feature"))
    return(gee_new("Feature", node_invocation(
      "Feature",
      list(geometry = gee_geometry(x), metadata = properties)
    )))
  }
  if (inherits(x, "sf")) {
    rlang::check_installed("sf")
    if (nrow(x) == 0) cli::cli_abort("{.arg x} has no rows.", call = NULL)
    props <- sf_properties(x[1, ])[[1]]
    properties <- properties %||% (if (length(props) > 0) props else NULL)
  }
  if (is.list(x) && identical(x$type, "Feature")) {
    properties <- properties %||% x$properties
    if (!is.null(x$id)) {
      properties <- c(properties %||% list(), list("system:index" = x$id))
    }
    x <- x$geometry
    geom <- if (is.null(x)) NULL else gee_geometry(x)
    return(gee_new("Feature", node_invocation("Feature", list(geometry = geom, metadata = properties))))
  }
  gee_new("Feature", node_invocation("Feature", list(geometry = gee_geometry(x), metadata = properties)))
}

#' Create an Earth Engine feature collection
#'
#' @param x One of:
#'   - a string: the id of a table asset, e.g. `"USDOS/LSIB_SIMPLE/2017"`;
#'   - an `sf` object (or `duckspatial_df`): one feature per row, with the
#'     attributes as properties. The data are sent inside the request, so
#'     this is meant for small data (up to a few thousand simple features);
#'   - a list of features (or values accepted by [gee_feature()]);
#'   - a geometry or a feature: a collection of one feature;
#'   - an Earth Engine object: cast to `FeatureCollection`.
#' @param geometry_column Optional name of the geometry column, only used
#'   when loading a table asset with several geometry columns.
#'
#' @returns A lazy Earth Engine `FeatureCollection`.
#' @family constructors
#' @export
#' @examples
#' countries <- gee_feature_collection("USDOS/LSIB_SIMPLE/2017")
#' countries
gee_feature_collection <- function(x, geometry_column = NULL) {
  assert_string(geometry_column, null_ok = TRUE)
  if (is_gee(x)) {
    if (gee_is(x, "FeatureCollection")) return(x)
    if (gee_is(x, "Geometry") || gee_is(x, "Feature")) {
      return(gee_new("FeatureCollection", node_invocation("Collection", list(features = list(gee_feature(x))))))
    }
    if (gee_is(x, "List")) {
      return(gee_new("FeatureCollection", node_invocation("Collection", list(features = x))))
    }
    return(gee_cast(x, "FeatureCollection"))
  }
  if (is.character(x) && length(x) == 1) {
    args <- list(tableId = x)
    args$geometryColumn <- geometry_column
    return(gee_new("FeatureCollection", node_invocation("Collection.loadTable", args)))
  }
  if (inherits(x, "duckspatial_df")) {
    rlang::check_installed("duckspatial")
    x <- duckspatial::ddbs_collect(x, as = "sf")
  }
  if (inherits(x, "SpatVector")) {
    rlang::check_installed("sf")
    x <- sf::st_as_sf(x)
  }
  if (inherits(x, c("sfc", "sfg"))) {
    rlang::check_installed("sf")
    x <- sf::st_sf(geometry = sf::st_geometry(if (inherits(x, "sfg")) sf::st_sfc(x, crs = 4326) else x))
  }
  if (inherits(x, "sf")) {
    return(feature_collection_from_sf(x))
  }
  if (is.list(x) && identical(x$type, "FeatureCollection")) {
    x <- x$features
  }
  if (is.list(x)) {
    features <- lapply(x, gee_feature)
    return(gee_new("FeatureCollection", node_invocation("Collection", list(features = features))))
  }
  cli::cli_abort("Cannot convert {.obj_type_friendly {x}} to an Earth Engine feature collection.", call = NULL)
}

#' One `Feature` per row of an sf object
#' @keywords internal
#' @noRd
feature_collection_from_sf <- function(x) {
  rlang::check_installed("sf")
  if (nrow(x) > 5000) {
    cli::cli_warn(c(
      "Sending {nrow(x)} features inside the request.",
      "i" = "Large data should be uploaded as an Earth Engine table asset instead."
    ))
  }
  geoms <- sf::st_geometry(x)
  info <- sf_target_crs(geoms)
  geoms <- info$x
  props <- sf_properties(x)
  geodesic <- if (is.null(info$crs)) NULL else FALSE
  features <- lapply(seq_along(geoms), function(i) {
    g <- geoms[[i]]
    geom <- if (sf::st_is_empty(g)) {
      NULL
    } else {
      geometry_from_geojson(sfg_to_geojson(g), proj = info$crs, geodesic = geodesic)
    }
    p <- props[[i]]
    gee_new("Feature", node_invocation(
      "Feature",
      list(geometry = geom, metadata = if (length(p) > 0) p else NULL)
    ))
  })
  gee_new("FeatureCollection", node_invocation("Collection", list(features = features)))
}

#' Attributes of an sf object as one named list per row
#'
#' Dates become milliseconds since the epoch and factors become strings.
#' @keywords internal
#' @noRd
sf_properties <- function(x) {
  df <- sf::st_drop_geometry(x)
  if (ncol(df) == 0) return(rep(list(list()), nrow(df)))
  for (nm in names(df)) {
    col <- df[[nm]]
    if (inherits(col, c("Date", "POSIXt"))) {
      df[[nm]] <- date_to_millis(col)
    } else if (is.factor(col)) {
      df[[nm]] <- as.character(col)
    } else if (is.list(col)) {
      cli::cli_abort("List column {.field {nm}} cannot be sent to Earth Engine.", call = NULL)
    }
  }
  lapply(seq_len(nrow(df)), function(i) {
    row <- lapply(df, function(col) col[[i]])
    row[order(names(row), method = "radix")]
  })
}

#' Create Earth Engine primitive values
#'
#' Create Earth Engine numbers, strings, lists, dictionaries and dates, or
#' cast an Earth Engine object (e.g. the result of `Dictionary.get`) to one of
#' these types, so that their methods become available.
#'
#' @param x A value or an Earth Engine object.
#' @param tz Optional time zone of a date string, e.g. `"Europe/Madrid"`.
#'
#' @returns A lazy Earth Engine object.
#' @name gee_primitives
#' @family constructors
#' @examples
#' gee_number(1)
#' gee_list(c("B4", "B3", "B2"))
#' gee_dictionary(list(a = 1, b = "x"))
#' gee_date("2024-06-01")
#' gee_date(as.Date("2024-06-01"))
NULL

#' @rdname gee_primitives
#' @export
gee_number <- function(x) {
  if (is_gee(x)) return(if (gee_is(x, "Number")) x else gee_cast(x, "Number"))
  if (!(is.numeric(x) || is.logical(x)) || length(x) != 1) {
    cli::cli_abort("{.arg x} must be a single number.", call = NULL)
  }
  gee_new("Number", node_constant(x))
}

#' @rdname gee_primitives
#' @export
gee_string <- function(x) {
  if (is_gee(x)) return(if (gee_is(x, "String")) x else gee_cast(x, "String"))
  assert_string(x)
  gee_new("String", node_constant(x))
}

#' @rdname gee_primitives
#' @export
gee_list <- function(x) {
  if (is_gee(x)) return(if (gee_is(x, "List")) x else gee_cast(x, "List"))
  if (inherits(x, c("Date", "POSIXt"))) {
    x <- lapply(seq_along(x), function(i) x[i])
  }
  if (is.atomic(x)) x <- as.list(unname(x))
  if (!is.list(x) || (!is.null(names(x)) && any(nzchar(names(x))))) {
    cli::cli_abort("{.arg x} must be a vector or an unnamed list.", call = NULL)
  }
  gee_new("List", node_constant(x))
}

#' @rdname gee_primitives
#' @export
gee_dictionary <- function(x = list()) {
  if (is_gee(x)) {
    if (gee_is(x, "Dictionary")) return(x)
    if (gee_is(x, "List")) {
      return(gee_new("Dictionary", node_invocation("Dictionary", list(input = x))))
    }
    return(gee_cast(x, "Dictionary"))
  }
  if (length(x) == 0) x <- empty_object()
  if (!is.list(x) || is.null(names(x)) || !all(nzchar(names(x)))) {
    cli::cli_abort("{.arg x} must be a named list.", call = NULL)
  }
  gee_new("Dictionary", node_constant(x))
}

#' @rdname gee_primitives
#' @export
gee_date <- function(x, tz = NULL) {
  assert_string(tz, null_ok = TRUE)
  if (is_gee(x)) {
    if (gee_is(x, "Date")) return(x)
    args <- list(value = x)
    args$timeZone <- tz
    return(gee_new("Date", node_invocation("Date", args)))
  }
  if (inherits(x, c("Date", "POSIXt"))) {
    if (length(x) != 1) cli::cli_abort("{.arg x} must be a single date.", call = NULL)
    return(gee_new("Date", node_invocation("Date", list(value = floor(date_to_millis(x))))))
  }
  if (is.numeric(x) && length(x) == 1) {
    return(gee_new("Date", node_invocation("Date", list(value = x))))
  }
  if (is.character(x) && length(x) == 1) {
    args <- list(value = x)
    args$timeZone <- tz
    return(gee_new("Date", node_invocation("Date", args)))
  }
  cli::cli_abort("Cannot convert {.obj_type_friendly {x}} to an Earth Engine date.", call = NULL)
}
