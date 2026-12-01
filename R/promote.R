# -----------------------------------------------------------------------------
# Promotion of arguments to the types expected by an algorithm
#
# Port of `ee._Promote` in the Python client: e.g. a string passed where an
# `Image` is expected becomes `Image.load(id = ...)`, a number becomes
# `Image.constant(value = ...)`, an sf object passed where a `Geometry` is
# expected becomes a geometry constructor, and an R function passed where an
# `Algorithm` is expected becomes an Earth Engine function definition.
# -----------------------------------------------------------------------------

#' Promote a value to an API type
#' @keywords internal
#' @noRd
gee_promote <- function(x, type, call = rlang::caller_env()) {
  if (is.null(x)) return(NULL)
  base <- gee_base_type(type)
  switch(base,
    Image = gee_image(x),
    Feature = if (gee_is(x, "Collection")) {
      gee_invoke("Feature", geometry = gee_invoke("Collection.geometry", collection = x))
    } else {
      gee_feature(x)
    },
    Element = promote_element(x, call = call),
    Geometry = if (gee_is(x, "Collection")) {
      gee_invoke("Collection.geometry", collection = x)
    } else {
      gee_geometry(x)
    },
    FeatureCollection = ,
    Collection = if (gee_is(x, "Collection")) x else gee_feature_collection(x),
    ImageCollection = gee_image_collection(x),
    Algorithm = promote_algorithm(x, call = call),
    Dictionary = if (is_gee(x) && !gee_is(x, "Dictionary")) gee_cast(x, "Dictionary") else x,
    String = if (is_gee(x) && !gee_is(x, "String")) gee_cast(x, "String") else x,
    List = gee_list(x),
    Number = ,
    Float = ,
    Double = ,
    Long = ,
    Integer = ,
    Short = ,
    Byte = if (is_gee(x) && !gee_is(x, "Number")) gee_cast(x, "Number") else x,
    Date = gee_date(x),
    promote_other(x, base, call = call)
  )
}

#' @keywords internal
#' @noRd
promote_element <- function(x, call = rlang::caller_env()) {
  if (gee_is(x, "Element")) return(x)
  if (gee_is(x, "Geometry") || is_spatial(x)) return(gee_feature(x))
  if (is_gee(x)) return(gee_cast(x, "Element"))
  cli::cli_abort("Cannot convert {.obj_type_friendly {x}} to an Earth Engine {.cls Element}.", call = call)
}

#' @keywords internal
#' @noRd
promote_algorithm <- function(x, call = rlang::caller_env()) {
  if (is_gee(x)) return(x)
  if (is.function(x)) {
    return(gee_function(x, rep("Object", length(formals(x))), call = call))
  }
  cli::cli_abort("Expected a function, not {.obj_type_friendly {x}}.", call = call)
}

#' Promotion to the remaining registered types (Reducer, Projection, ...)
#' @keywords internal
#' @noRd
promote_other <- function(x, base, call = rlang::caller_env()) {
  if (!exists(base, envir = .gee_cls, inherits = FALSE)) return(x)
  if (gee_is(x, base)) return(x)
  ctor <- .gee_api$algorithms[[base]]
  if (is_gee(x)) {
    # A computed object of another type: wrap in the server constructor when
    # there is one (e.g. a List promoted to an Array), else cast.
    if (is.null(ctor) || gee_type(x) == "ComputedObject") return(gee_cast(x, base))
    return(gee_apply(base, list(x), call = call))
  }
  if (!is.null(ctor)) {
    return(gee_apply(base, list(x), call = call))
  }
  if (is.character(x) && length(x) == 1) {
    # The name of a static method, e.g. "mean" for a Reducer.
    alg <- paste0(base, ".", x)
    if (!is.null(.gee_api$algorithms[[alg]])) return(gee_apply(alg, list(), call = call))
    cli::cli_abort("Unknown algorithm {.val {alg}}.", call = call)
  }
  x
}
