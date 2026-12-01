# -----------------------------------------------------------------------------
# Session initialization
# -----------------------------------------------------------------------------

#' Connect to Google Earth Engine
#'
#' Finds credentials (see [gee_auth()]), sets the Google Cloud project used
#' for all requests and checks the connection with a small computation. Since
#' November 2024, Earth Engine requires a Cloud project registered for Earth
#' Engine (for commercial or noncommercial use) with the Earth Engine API
#' enabled.
#'
#' The project is taken from, in order: `project`, the option
#' `gee4r.project`, the environment variables `EARTHENGINE_PROJECT` and
#' `GOOGLE_CLOUD_PROJECT`, and the quota project of the credentials.
#'
#' @param project Google Cloud project id.
#' @param credentials Optional credentials passed to [gee_auth()]. When
#'   `NULL`, the credentials of the session are used, or searched for.
#' @param quiet Logical. Suppress messages?
#'
#' @returns `TRUE`, invisibly.
#' @family authentication
#' @export
#' @examplesIf interactive()
#' gee_initialize(project = "my-project")
gee_initialize <- function(project = NULL, credentials = NULL, quiet = NULL) {
  assert_string(project, null_ok = TRUE)
  quiet <- gee_quiet(quiet)
  if (!is.null(credentials) || is.null(.gee_env$auth)) {
    gee_auth(credentials = credentials, quiet = TRUE)
  }
  creds <- .gee_env$auth
  project <- project %||%
    getOption("gee4r.project") %||%
    env_or_null("EARTHENGINE_PROJECT") %||%
    env_or_null("GOOGLE_CLOUD_PROJECT") %||%
    creds$project
  if (is.null(project)) {
    cli::cli_abort(
      c(
        "No Google Cloud project found.",
        "i" = "Use {.code gee_initialize(project = \"my-project\")} or set {.envvar EARTHENGINE_PROJECT}.",
        "i" = "The project must be registered for Earth Engine: {.url https://code.earthengine.google.com/register}."
      ),
      call = NULL
    )
  }
  .gee_env$project <- project
  .gee_env$initialized <- FALSE
  .gee_env$live_algorithms <- NULL

  check <- list(result = "0", values = list("0" = list(constantValue = 1)))
  tryCatch(
    gee_compute_value(check),
    error = function(e) {
      .gee_env$project <- NULL
      cli::cli_abort("Could not connect to Earth Engine with project {.val {project}}.", parent = e, call = NULL)
    }
  )
  .gee_env$initialized <- TRUE
  if (!quiet) {
    cli::cli_alert_success(
      "Connected to Earth Engine with project {.val {project}} ({creds$type} credentials from {.path {creds$source}})."
    )
  }
  invisible(TRUE)
}

#' Is the session connected to Earth Engine?
#'
#' @returns `TRUE` after a successful [gee_initialize()].
#' @family authentication
#' @export
#' @examples
#' gee_is_initialized()
gee_is_initialized <- function() {
  isTRUE(.gee_env$initialized)
}

#' Information about the current session
#'
#' @returns Invisibly, a list with the project, the credentials type and
#'   source, and whether the session is initialized.
#' @family authentication
#' @export
#' @examples
#' gee_session()
gee_session <- function() {
  creds <- .gee_env$auth
  out <- list(
    initialized = gee_is_initialized(),
    project = .gee_env$project,
    credentials = if (is.null(creds)) NULL else credentials_summary(creds)
  )
  cli::cli_text("{.strong Earth Engine session}")
  cli::cli_bullets(c(
    "*" = "Initialized: {out$initialized}",
    "*" = "Project: {out$project %||% '<none>'}",
    "*" = "Credentials: {if (is.null(creds)) '<none>' else paste0(creds$type, ' (', creds$source, ')')}",
    if (!is.null(creds$client_email)) c("*" = "Account: {creds$client_email}")
  ))
  invisible(out)
}

#' Current project (errors when not initialized)
#' @keywords internal
#' @noRd
gee_project <- function(call = rlang::caller_env()) {
  project <- .gee_env$project
  if (is.null(project)) {
    cli::cli_abort("Not connected to Earth Engine. Call {.fn gee_initialize} first.", call = call)
  }
  project
}

#' @keywords internal
#' @noRd
env_or_null <- function(name) {
  v <- Sys.getenv(name)
  if (nzchar(v)) v else NULL
}
