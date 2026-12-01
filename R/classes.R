# -----------------------------------------------------------------------------
# S7 classes for Earth Engine types
#
# All classes are stored in the `.gee_cls` registry keyed by Earth Engine type
# name, so that names like `Filter` or `Date` do not mask base R functions
# inside the package. The hierarchy mirrors the Python client:
#
# ComputedObject
# |- Element
# |  |- Image
# |  |- Feature
# |  |- Collection
# |     |- ImageCollection
# |     |- FeatureCollection
# |- Geometry, Number, String, List, Dictionary, Date, Function
# |- ... one class per remaining type in the algorithm list (gen_classes.R)
# -----------------------------------------------------------------------------

.gee_cls <- new.env(parent = emptyenv())

ComputedObject <- S7::new_class(
  "ComputedObject",
  package = "gee4r",
  properties = list(node = S7::class_any)
)
assign("ComputedObject", ComputedObject, envir = .gee_cls)

#' Register an S7 class for an Earth Engine type
#' @keywords internal
#' @noRd
gee_register_class <- function(name, parent = "ComputedObject") {
  if (exists(name, envir = .gee_cls, inherits = FALSE)) {
    return(invisible(get(name, envir = .gee_cls)))
  }
  cls <- S7::new_class(name, parent = get(parent, envir = .gee_cls), package = "gee4r")
  assign(name, cls, envir = .gee_cls)
  invisible(cls)
}

gee_register_class("Element")
gee_register_class("Image", "Element")
gee_register_class("Feature", "Element")
gee_register_class("Collection", "Element")
gee_register_class("ImageCollection", "Collection")
gee_register_class("FeatureCollection", "Collection")
gee_register_class("Geometry")
gee_register_class("Number")
gee_register_class("String")
gee_register_class("List")
gee_register_class("Dictionary")
gee_register_class("Date")
gee_register_class("Function")

# Types that the API uses for numbers and booleans.
.gee_number_types <- c("Number", "Float", "Double", "Integer", "Long", "Short", "Byte", "Boolean")

#' Base type of an API type string
#'
#' `"Image<unknown bands>"` -> `"Image"`, `"List<String>"` -> `"List"`,
#' `"<any>"` -> `"Object"`.
#' @keywords internal
#' @noRd
gee_base_type <- function(type) {
  if (is.null(type) || length(type) == 0 || is.na(type)) return("Object")
  base <- sub("<.*$", "", type)
  if (!nzchar(base)) "Object" else base
}

#' Name of the registered class used for an API type
#' @keywords internal
#' @noRd
gee_class_name <- function(type) {
  base <- gee_base_type(type)
  if (base %in% .gee_number_types) return("Number")
  if (base == "Algorithm") return("Function")
  if (exists(base, envir = .gee_cls, inherits = FALSE)) base else "ComputedObject"
}

#' Create a gee object of a given type from a node
#' @keywords internal
#' @noRd
gee_new <- function(type, node) {
  cls <- get(gee_class_name(type), envir = .gee_cls)
  cls(node = node)
}

#' Re-interpret a gee object as another type (client-side cast, no new node)
#' @keywords internal
#' @noRd
gee_cast <- function(x, type) {
  gee_new(type, x@node)
}

#' Test whether an object is an Earth Engine object
#'
#' @param x Any R object.
#' @returns `TRUE` if `x` is a lazy Earth Engine object created by gee4r.
#' @export
#' @examples
#' is_gee(1)
#' is_gee(gee_number(1))
is_gee <- function(x) {
  S7::S7_inherits(x, ComputedObject)
}

#' Earth Engine type of a gee object (e.g. `"Image"`)
#' @keywords internal
#' @noRd
gee_type <- function(x) {
  S7::S7_class(x)@name
}

#' Class chain of a gee object, most specific first
#'
#' For an `Image`: `c("Image", "Element", "ComputedObject")`.
#' @keywords internal
#' @noRd
gee_class_chain <- function(x) {
  cls <- setdiff(class(x), "S7_object")
  sub("^gee4r::", "", cls)
}

#' Does the class chain of `x` include `type`?
#' @keywords internal
#' @noRd
gee_is <- function(x, type) {
  is_gee(x) && any(gee_class_chain(x) %in% type)
}

#' Is `second` a subtype of `first`? (port of `ee_types.isSubtype`)
#' @keywords internal
#' @noRd
gee_is_subtype <- function(first, second) {
  if (identical(first, second)) return(TRUE)
  switch(first,
    Element = second %in% c("Element", "Image", "Feature", "Collection", "ImageCollection", "FeatureCollection"),
    FeatureCollection = ,
    Collection = second %in% c("Collection", "ImageCollection", "FeatureCollection"),
    Object = TRUE,
    FALSE
  )
}
