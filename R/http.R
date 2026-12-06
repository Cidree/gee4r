# -----------------------------------------------------------------------------
# HTTP requests to the Earth Engine REST API
# -----------------------------------------------------------------------------

#' @keywords internal
#' @noRd
gee_base_url <- function(call = rlang::caller_env()) {
  gee_url_option("base_url", "https://earthengine.googleapis.com", call = call)
}

#' @keywords internal
#' @noRd
gee_user_agent <- function() {
  sprintf(
    "gee4r/%s (R %s)",
    utils::packageVersion("gee4r"),
    paste(R.version$major, R.version$minor, sep = ".")
  )
}

#' Build an authenticated request to `v1/projects/{project}/{endpoint}`
#'
#' @param endpoint Path relative to the project, e.g. `"value:compute"`.
#' @param body Optional R structure sent as JSON.
#' @param query Optional named list of query parameters.
#' @keywords internal
#' @noRd
gee_request <- function(endpoint, body = NULL, query = list(), call = rlang::caller_env()) {
  project <- gee_project(call = call)
  gee_request_resource(
    paste("projects", project, endpoint, sep = "/"),
    body = body, query = query, call = call
  )
}

#' Build an authenticated request to `v1/{name}`
#'
#' Like `gee_request()`, for a full resource name such as
#' `"projects/p/operations/ID"` (which may belong to another project).
#' `method` overrides the HTTP method (GET, or POST with a body), e.g.
#' `"DELETE"` or `"PATCH"`.
#' @keywords internal
#' @noRd
gee_request_resource <- function(name, body = NULL, query = list(), method = NULL,
                                 call = rlang::caller_env()) {
  project <- gee_project(call = call)
  req <- httr2::request(gee_base_url(call = call)) |>
    httr2::req_url_path_append("v1", name) |>
    httr2::req_auth_bearer_token(gee_token(call = call)) |>
    httr2::req_headers(`x-goog-user-project` = project) |>
    httr2::req_user_agent(gee_user_agent()) |>
    httr2::req_retry(
      max_tries = 5,
      is_transient = function(resp) httr2::resp_status(resp) %in% c(429, 502, 503, 504)
    ) |>
    httr2::req_error(body = gee_error_body)
  if (!is.null(body)) {
    req <- httr2::req_body_raw(req, as.character(to_json(body)), type = "application/json")
  }
  if (length(query) > 0) {
    req <- httr2::req_url_query(req, !!!query)
  }
  if (!is.null(method)) {
    req <- httr2::req_method(req, method)
  }
  req
}

#' Perform a request and parse the JSON response
#' @keywords internal
#' @noRd
gee_perform_json <- function(req) {
  httr2::req_perform(req) |>
    httr2::resp_body_json(simplifyVector = FALSE)
}

#' Error message from a Google API error response
#' @keywords internal
#' @noRd
gee_error_body <- function(resp) {
  b <- tryCatch(httr2::resp_body_json(resp), error = function(e) NULL)
  msg <- b$error$message
  status <- b$error$status
  hint <- switch(status %||% "",
    PERMISSION_DENIED = paste(
      "Check that the project is registered for Earth Engine, that the Earth",
      "Engine API is enabled, and that your account can use it."
    ),
    UNAUTHENTICATED = "Your credentials are invalid or expired. Log in again (see `gee_auth()`).",
    NULL
  )
  c(if (is.character(msg)) msg, "i" = hint)
}

#' Evaluate an expression on the server (`value:compute`)
#' @keywords internal
#' @noRd
gee_compute_value <- function(expression, call = rlang::caller_env()) {
  gee_request("value:compute", body = list(expression = expression), call = call) |>
    gee_perform_json()
}

#' Fetch the live algorithm list (`GET projects/{p}/algorithms`)
#' @keywords internal
#' @noRd
gee_fetch_algorithms <- function() {
  gee_request("algorithms") |>
    gee_perform_json()
}
