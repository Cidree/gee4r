.onLoad <- function(libname, pkgname) {
  S7::methods_register()

  op <- options()
  defaults <- list(
    gee4r.base_url = "https://earthengine.googleapis.com",
    gee4r.max_active = 4L,
    gee4r.info_max_depth = 4,
    gee4r.info_max_items = 10,
    gee4r.max_request_mb = 32,
    gee4r.quiet = FALSE
  )
  toset <- !(names(defaults) %in% names(op))
  if (any(toset)) options(defaults[toset])

  # `$` autocompletion for S7 classes (class names contain "gee4r::").
  registerS3method(
    ".DollarNames", "gee4r::ComputedObject", dollar_names_gee,
    envir = asNamespace("utils")
  )
  # Operators and math functions (see ops.R). S3 group methods on the S7
  # class names take precedence over S7's own `Ops.S7_object`.
  registerS3method("Ops", "gee4r::ComputedObject", ops_gee, envir = baseenv())
  registerS3method("Math", "gee4r::ComputedObject", math_gee, envir = baseenv())
  invisible()
}
