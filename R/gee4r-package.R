#' @keywords internal
"_PACKAGE"

## usethis namespace: start
#' @importFrom rlang %||%
## usethis namespace: end
NULL

# Package-level mutable state: credentials, token, project, live algorithm
# list. Never exported.
.gee_env <- new.env(parent = emptyenv())
