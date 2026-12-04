# -----------------------------------------------------------------------------
# `$` methods (JavaScript/Python-style calls) and the `gee` namespace
#
#   img$select("B4")$rename("red")      # instance methods
#   gee$Reducer$mean()                  # static methods
#   gee$Image("USGS/SRTMGL1_003")       # constructors
#   gee$Algorithms$If(cond, a, b)       # any algorithm by its full name
#
# Methods resolve to the same algorithms as the generated `gee_*()`
# functions. Hand-written helpers (e.g. `map`, `filterDate`) take precedence
# over the algorithms with the same name.
# -----------------------------------------------------------------------------

# Hand-written instance methods, by class: method name -> R function name.
.gee_sugar_methods <- list(
  ComputedObject = c(getInfo = "gee_get_info", serialize = "gee_serialize"),
  Image = c(
    select = "gee_image_select", rename = "gee_image_rename", clip = "gee_image_clip",
    expression = "gee_image_expression",
    getThumbURL = "image_get_thumb_url", getDownloadURL = "image_get_download_url"
  ),
  Collection = c(
    filterDate = "gee_collection_filter_date",
    filterBounds = "gee_collection_filter_bounds",
    map = "gee_collection_map",
    iterate = "gee_collection_iterate",
    first = "gee_collection_first",
    sort = "gee_collection_sort"
  ),
  ImageCollection = c(
    select = "gee_image_collection_select",
    getVideoThumbURL = "collection_get_video_thumb_url",
    getFilmstripThumbURL = "collection_get_filmstrip_thumb_url"
  ),
  FeatureCollection = c(
    select = "gee_feature_collection_select",
    getDownloadURL = "fc_get_download_url"
  )
)

# Hand-written static methods, by namespace: method name -> R function name.
.gee_sugar_statics <- list(
  Filter = c(
    eq = "gee_filter_eq", neq = "gee_filter_neq",
    lt = "gee_filter_lt", lte = "gee_filter_lte",
    gt = "gee_filter_gt", gte = "gee_filter_gte",
    inList = "gee_filter_in_list",
    date = "gee_filter_date", bounds = "gee_filter_bounds", geometry = "gee_filter_bounds",
    and = "gee_filter_and", And = "gee_filter_and",
    or = "gee_filter_or", Or = "gee_filter_or"
  ),
  Geometry = c(
    Point = "gee_geometry_point", MultiPoint = "gee_geometry_multi_point",
    LineString = "gee_geometry_line_string", LinearRing = "gee_geometry_linear_ring",
    MultiLineString = "gee_geometry_multi_line_string", Polygon = "gee_geometry_polygon",
    MultiPolygon = "gee_geometry_multi_polygon", Rectangle = "gee_geometry_rectangle",
    BBox = "gee_geometry_bbox"
  )
)

# Constructors of the `gee` namespace: type -> R function name.
.gee_constructors <- c(
  Image = "gee_image", ImageCollection = "gee_image_collection",
  Feature = "gee_feature", FeatureCollection = "gee_feature_collection",
  Geometry = "gee_geometry", Number = "gee_number", String = "gee_string",
  List = "gee_list", Dictionary = "gee_dictionary", Date = "gee_date"
)

#' Look up a name in a named character vector (NULL when absent)
#' @keywords internal
#' @noRd
lookup <- function(x, name) {
  if (!is.null(x) && name %in% names(x)) x[[name]] else NULL
}

#' Get a function of the package namespace by name
#' @keywords internal
#' @noRd
gee_fun <- function(name) {
  get(name, envir = asNamespace("gee4r"), mode = "function")
}

#' Call an R function with snake_case translation of camelCase arguments
#' @keywords internal
#' @noRd
call_translated <- function(fn, args) {
  nms <- names(args)
  if (!is.null(nms)) {
    fmls <- names(formals(fn))
    snake <- to_snake(nms)
    use_snake <- nzchar(nms) & !nms %in% fmls & snake %in% fmls
    nms[use_snake] <- snake[use_snake]
    names(args) <- nms
  }
  do.call(fn, args)
}

#' Resolve `x$name` on an Earth Engine object
#' @keywords internal
#' @noRd
gee_dollar <- function(x, name) {
  chain <- gee_class_chain(x)
  for (cls in chain) {
    fname <- lookup(.gee_sugar_methods[[cls]], name)
    if (!is.null(fname)) {
      fn <- gee_fun(fname)
      return(function(...) call_translated(fn, c(list(x), list(...))))
    }
    alg <- lookup(.gee_api$methods[[cls]], name)
    if (!is.null(alg)) {
      return(function(...) gee_apply(alg, c(list(x), list(...))))
    }
  }
  candidates <- gee_dollar_names(x)
  close <- candidates[utils::adist(tolower(name), tolower(candidates)) <= 2]
  cli::cli_abort(
    c(
      "{.cls {gee_type(x)}} has no method {.fn {name}}.",
      "i" = if (length(close) > 0) "Did you mean {.or {.fn {close}}}?"
    ),
    call = NULL
  )
}

#' All `$` methods available for an object
#' @keywords internal
#' @noRd
gee_dollar_names <- function(x) {
  chain <- gee_class_chain(x)
  nms <- unlist(lapply(chain, function(cls) {
    c(names(.gee_sugar_methods[[cls]]), names(.gee_api$methods[[cls]]))
  }))
  sort(unique(nms))
}

# local(): see print.R.
local({
  S7::method(`$`, ComputedObject) <- function(x, name) {
    gee_dollar(x, name)
  }
})

#' Autocompletion of `$` methods (registered in `.onLoad()`)
#' @keywords internal
#' @noRd
dollar_names_gee <- function(x, pattern = "") {
  nms <- gee_dollar_names(x)
  nms[grepl(pattern, nms)]
}

# -- The `gee` namespace -------------------------------------------------------

#' Earth Engine namespace for JavaScript/Python-style code
#'
#' `gee` gives access to Earth Engine constructors and static methods with
#' the same names as in the JavaScript and Python clients, which makes it
#' easy to port existing scripts:
#'
#' - `gee$Image("USGS/SRTMGL1_003")`, `gee$ImageCollection(...)`,
#'   `gee$FeatureCollection(...)`, `gee$Geometry$Point(c(x, y))`, ...
#' - static methods, e.g. `gee$Reducer$mean()`, `gee$Filter$eq("name", 1)`,
#'   `gee$Image$constant(1)`;
#' - any algorithm by its full name, e.g. `gee$Algorithms$If(...)`.
#'
#' Methods of objects are called with `$` as well:
#' `gee$Image("USGS/SRTMGL1_003")$select("elevation")`.
#'
#' @format An object of class `gee_namespace`.
#' @family low-level
#' @export
#' @examples
#' dem <- gee$Image("USGS/SRTMGL1_003")
#' slope <- gee$Terrain$slope(dem)
#' gee$Reducer$mean()
#' gee$Filter$eq("country_na", "Spain")
gee <- structure(list(), class = "gee_namespace")

#' @export
`$.gee_namespace` <- function(x, name) {
  if (identical(name, "Algorithms")) {
    return(gee_tree(.gee_api$tree, "Algorithms"))
  }
  known <- c(
    names(.gee_constructors), names(.gee_sugar_statics), names(.gee_api$statics),
    ls(.gee_cls)
  )
  if (!name %in% known) {
    cli::cli_abort("{.code gee${name}} does not exist.", call = NULL)
  }
  gee_static(name)
}

#' @export
print.gee_namespace <- function(x, ...) {
  cat("<gee namespace> Use gee$Image(...), gee$Reducer$mean(), gee$Algorithms$..., ...\n")
  invisible(x)
}

#' @exportS3Method utils::.DollarNames
.DollarNames.gee_namespace <- function(x, pattern = "") {
  nms <- sort(unique(c(
    "Algorithms", names(.gee_constructors), names(.gee_sugar_statics),
    names(.gee_api$statics)
  )))
  nms[grepl(pattern, nms)]
}

#' A static namespace: callable as a constructor, `$` gives static methods
#' @keywords internal
#' @noRd
gee_static <- function(type) {
  ctor <- function(...) gee_construct(type, list(...))
  structure(ctor, class = "gee_static", type = type)
}

#' Construct an object of a type: hand-written constructor, server
#' constructor or cast
#' @keywords internal
#' @noRd
gee_construct <- function(type, args) {
  fname <- lookup(.gee_constructors, type)
  if (!is.null(fname)) return(call_translated(gee_fun(fname), args))
  if (!is.null(.gee_api$algorithms[[type]])) return(gee_apply(type, args))
  if (length(args) == 1 && is_gee(args[[1]]) && exists(type, envir = .gee_cls)) {
    return(gee_cast(args[[1]], type))
  }
  cli::cli_abort("{.code gee${type}()} cannot be called with these arguments.", call = NULL)
}

#' @export
`$.gee_static` <- function(x, name) {
  type <- attr(x, "type")
  fname <- lookup(.gee_sugar_statics[[type]], name)
  if (!is.null(fname)) {
    fn <- gee_fun(fname)
    return(function(...) call_translated(fn, list(...)))
  }
  alg <- lookup(.gee_api$statics[[type]], name)
  if (!is.null(alg)) {
    return(function(...) gee_apply(alg, list(...)))
  }
  sub <- .gee_api$tree[[type]][[name]]
  if (is.list(sub)) return(gee_tree(sub, paste0(type, ".", name)))
  if (is.character(sub)) return(function(...) gee_apply(sub, list(...)))
  cli::cli_abort("{.code gee${type}${name}} does not exist.", call = NULL)
}

#' @export
print.gee_static <- function(x, ...) {
  cat(sprintf("<gee namespace: %s>\n", attr(x, "type")))
  invisible(x)
}

#' @exportS3Method utils::.DollarNames
.DollarNames.gee_static <- function(x, pattern = "") {
  type <- attr(x, "type")
  nms <- sort(unique(c(names(.gee_sugar_statics[[type]]), names(.gee_api$statics[[type]]))))
  nms[grepl(pattern, nms)]
}

#' A node of the `gee$Algorithms` tree
#' @keywords internal
#' @noRd
gee_tree <- function(node, path) {
  structure(list(), class = "gee_tree", node = node, path = path)
}

#' @export
`$.gee_tree` <- function(x, name) {
  node <- attr(x, "node")[[name]]
  path <- paste0(attr(x, "path"), ".", name)
  if (is.list(node)) return(gee_tree(node, path))
  if (is.character(node)) return(function(...) gee_apply(node, list(...)))
  cli::cli_abort("{.code gee${gsub('.', '$', path, fixed = TRUE)}} does not exist.", call = NULL)
}

#' @export
print.gee_tree <- function(x, ...) {
  cat(sprintf("<gee algorithms: %s>\n", attr(x, "path")))
  invisible(x)
}

#' @exportS3Method utils::.DollarNames
.DollarNames.gee_tree <- function(x, pattern = "") {
  nms <- sort(names(attr(x, "node")))
  nms[grepl(pattern, nms)]
}
