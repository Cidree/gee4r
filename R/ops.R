#' Operators and math functions on Earth Engine objects
#'
#' @description
#' `Image` and `Number` objects work with the usual R operators and math
#' functions. Each one builds the matching Earth Engine algorithm, so
#' `nir - red` is the same as `gee_image_subtract(nir, red)`.
#'
#' | R                                   | Earth Engine                                      |
#' |-------------------------------------|---------------------------------------------------|
#' | `+`, `-`, `*`, `/`, `^`, `%%`       | `add`, `subtract`, `multiply`, `divide`, `pow`, `mod` |
#' | `%/%`                               | `divide` followed by `floor`                      |
#' | `==`, `!=`, `<`, `<=`, `>`, `>=`    | `eq`, `neq`, `lt`, `lte`, `gt`, `gte`             |
#' | `&`, `|`, `!`                       | `and`, `or`, `not`                                |
#' | `-x`                                | `multiply(x, -1)`                                 |
#' | `abs()`, `sign()`, `sqrt()`, `exp()`| `abs`, `signum`, `sqrt`, `exp`                    |
#' | `floor()`, `ceiling()`, `round()`   | `floor`, `ceil`, `round`                          |
#' | `log()`, `log10()`, `log2()`, `log1p()` | `log`, `log10` (`log(x, base)` divides by `log(base)`) |
#' | `cos()`, `sin()`, `tan()`, `acos()`, `asin()`, `atan()`, `cosh()`, `sinh()`, `tanh()` | same names |
#' | `gamma()`, `digamma()`, `trigamma()`| same names                                        |
#'
#' The result is an `Image` when any of the arguments is an `Image`, and a
#' `Number` when both are numbers (an Earth Engine `Number` or a single R
#' number). Earth Engine applies image operations band by band, so both images
#' need the same number of bands, or one of them must have a single band.
#'
#' Operators do not work on other types: map a function over an
#' `ImageCollection` with [gee_collection_map()], and use the `gee_*()`
#' functions for strings, lists and dictionaries. `round()` only rounds to whole
#' numbers, and functions without an Earth Engine equivalent (e.g. `trunc()`,
#' `cumsum()`) give an error.
#'
#' @returns A lazy Earth Engine `Image`, or a `Number` when no argument is an
#'   image. Nothing is computed until the result is requested.
#' @name gee_operators
#' @examples
#' \dontrun{
#' gee_initialize()
#' s2 <- gee_image_collection("COPERNICUS/S2_SR_HARMONIZED") |>
#'   gee_collection_filter_date("2024-06-01", "2024-09-01") |>
#'   gee_collection_filter_bounds(c(-3.9, 40.3, -3.5, 40.6)) |>
#'   gee_image_collection_median()
#' nir <- gee_image_select(s2, "B8")
#' red <- gee_image_select(s2, "B4")
#' ndvi <- (nir - red) / (nir + red)
#' vegetation <- ndvi > 0.4 & ndvi <= 1
#'
#' gee_get_info(sqrt(gee_number(16)) + 1)
#' }
NULL

# Binary operators: R generic -> Earth Engine method name.
.gee_ops <- c(
  "+" = "add", "-" = "subtract", "*" = "multiply", "/" = "divide",
  "^" = "pow", "%%" = "mod",
  "==" = "eq", "!=" = "neq", "<" = "lt", "<=" = "lte", ">" = "gt", ">=" = "gte",
  "&" = "and", "|" = "or"
)

# Math functions: R generic -> Earth Engine method name.
.gee_math <- c(
  abs = "abs", sign = "signum", sqrt = "sqrt", exp = "exp",
  floor = "floor", ceiling = "ceil", round = "round",
  cos = "cos", sin = "sin", tan = "tan", acos = "acos", asin = "asin", atan = "atan",
  cosh = "cosh", sinh = "sinh", tanh = "tanh",
  gamma = "gamma", digamma = "digamma", trigamma = "trigamma",
  log = "log", log10 = "log10"
)

#' `Ops` group method for Earth Engine objects (registered in `.onLoad()`)
#' @keywords internal
#' @noRd
ops_gee <- function(e1, e2) {
  generic <- .Generic
  if (missing(e2)) {
    family <- gee_ops_family(list(e1), generic)
    return(switch(generic,
      "+" = e1,
      "-" = gee_ops_call(family, "multiply", e1, -1),
      "!" = gee_ops_call(family, "not", e1),
      cli::cli_abort("Unary {.code {generic}} is not supported for Earth Engine objects.", call = NULL)
    ))
  }
  family <- gee_ops_family(list(e1, e2), generic)
  if (generic == "%/%") {
    return(gee_ops_call(family, "floor", gee_ops_call(family, "divide", e1, e2)))
  }
  gee_ops_call(family, .gee_ops[[generic]], e1, e2)
}

#' `Math` group method for Earth Engine objects (registered in `.onLoad()`)
#' @keywords internal
#' @noRd
math_gee <- function(x, ...) {
  generic <- .Generic
  family <- gee_ops_family(list(x), paste0(generic, "()"))
  dots <- list(...)
  switch(generic,
    log = {
      base <- if (length(dots) > 0) dots[[1]] else exp(1)
      if (identical(base, exp(1))) {
        gee_ops_call(family, "log", x)
      } else if (identical(as.numeric(base), 10)) {
        gee_ops_call(family, "log10", x)
      } else {
        ops_divide(family, gee_ops_call(family, "log", x), log(base))
      }
    },
    log2 = ops_divide(family, gee_ops_call(family, "log", x), log(2)),
    log1p = gee_ops_call(family, "log", gee_ops_call(family, "add", x, 1)),
    round = {
      digits <- if (length(dots) > 0) dots[[1]] else 0
      if (!identical(as.numeric(digits), 0)) {
        cli::cli_abort(
          c(
            "Earth Engine only rounds to whole numbers.",
            "i" = "Use {.code round(x * 10^digits) / 10^digits} instead of {.code round(x, digits)}."
          ),
          call = NULL
        )
      }
      gee_ops_call(family, "round", x)
    },
    {
      if (!generic %in% names(.gee_math)) {
        cli::cli_abort(
          "{.fn {generic}} is not supported for Earth Engine objects.",
          call = NULL
        )
      }
      gee_ops_call(family, .gee_math[[generic]], x)
    }
  )
}

ops_divide <- function(family, e1, e2) {
  gee_ops_call(family, "divide", e1, e2)
}

#' Result family of an operation: `"image"` or `"number"`
#' @keywords internal
#' @noRd
gee_ops_family <- function(args, generic) {
  for (x in args) {
    if (is_gee(x)) {
      if (gee_is(x, c("Image", "Number"))) next
      hint <- if (gee_is(x, "ImageCollection")) {
        "Map a function over the collection with {.fn gee_collection_map}."
      } else {
        "Operators and math functions work on {.cls Image} and {.cls Number} objects."
      }
      cli::cli_abort(
        c("Can't use {.code {generic}} with an Earth Engine {.cls {gee_type(x)}}.", "i" = hint),
        call = NULL
      )
    }
    if (!(is.numeric(x) || is.logical(x)) || length(x) != 1) {
      cli::cli_abort(
        c(
          "Can't use {.code {generic}} with {.obj_type_friendly {x}}.",
          "i" = "Combine Earth Engine objects with single numbers; build multi-band constants with {.fn gee_image}."
        ),
        call = NULL
      )
    }
  }
  is_image <- vapply(args, gee_is, logical(1), type = "Image")
  if (any(is_image)) "image" else "number"
}

#' Call the generated function for an operation, e.g. `gee_image_add()`
#' @keywords internal
#' @noRd
gee_ops_call <- function(family, method, ...) {
  fn <- get(paste0("gee_", family, "_", method), envir = asNamespace("gee4r"), mode = "function")
  fn(...)
}
