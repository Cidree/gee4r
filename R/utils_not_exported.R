# -----------------------------------------------------------------------------
# Small internal helpers
# -----------------------------------------------------------------------------

#' Convert camelCase / PascalCase identifiers to snake_case
#'
#' `"normalizedDifference"` -> `"normalized_difference"`,
#' `"ImageCollection"` -> `"image_collection"`, `"SNIC"` -> `"snic"`,
#' `"GMeans"` -> `"g_means"`, `"HSVToRGB"` -> `"hsv_to_rgb"`.
#' @keywords internal
#' @noRd
to_snake <- function(x) {
  x <- gsub("([A-Z]+)([A-Z][a-z])", "\\1_\\2", x, perl = TRUE)
  x <- gsub("([a-z0-9])([A-Z])", "\\1_\\2", x, perl = TRUE)
  tolower(x)
}

#' Convert snake_case identifiers to lowerCamelCase
#' @keywords internal
#' @noRd
to_camel <- function(x) {
  gsub("_([a-z0-9])", "\\U\\1", x, perl = TRUE)
}

#' An empty list that serializes to a JSON object (`{}`)
#' @keywords internal
#' @noRd
empty_object <- function() {
  structure(list(), names = character(0))
}

#' Build a named list from values and names (keeps `{}` when empty)
#' @keywords internal
#' @noRd
named_list <- function(values, names) {
  if (length(values) == 0) return(empty_object())
  stats::setNames(values, names)
}

#' Sort strings by code point, as Python does (locale independent)
#' @keywords internal
#' @noRd
sort_keys <- function(x) {
  if (length(x) == 0) return(character(0))
  sort(x, method = "radix")
}

#' Serialize an R structure to JSON text the way the Earth Engine API expects
#'
#' Length-1 atomics become scalars; arrays must be unnamed lists.
#' @keywords internal
#' @noRd
to_json <- function(x, pretty = FALSE) {
  jsonlite::toJSON(
    x,
    auto_unbox = TRUE,
    digits = NA,
    null = "null",
    na = "null",
    pretty = pretty
  )
}

#' Is the code running interactively and not in tests?
#' @keywords internal
#' @noRd
is_interactive <- function() {
  interactive() && !identical(Sys.getenv("TESTTHAT"), "true")
}

#' Current value of a gee4r option
#' @keywords internal
#' @noRd
gee_option <- function(name, default = NULL) {
  getOption(paste0("gee4r.", name), default)
}

#' Is `x` an https URL (or http on localhost, for test servers)?
#' @keywords internal
#' @noRd
is_https_url <- function(x) {
  is.character(x) && length(x) == 1 && !is.na(x) &&
    grepl("^(https://|http://(localhost|127\\.0\\.0\\.1)(:[0-9]+)?(/|$))", x)
}

#' A URL option that receives the access token: it must use https
#' @keywords internal
#' @noRd
gee_url_option <- function(name, default, call = rlang::caller_env()) {
  url <- gee_option(name, default)
  if (!is_https_url(url)) {
    cli::cli_abort(
      c(
        "Option {.code gee4r.{name}} must be an https URL, not {.val {url}}.",
        "i" = "Requests send your access token to it."
      ),
      call = call
    )
  }
  sub("/+$", "", url)
}

#' Is gee4r in quiet mode?
#' @keywords internal
#' @noRd
gee_quiet <- function(quiet = NULL) {
  quiet %||% isTRUE(gee_option("quiet", FALSE))
}
