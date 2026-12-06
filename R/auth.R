# -----------------------------------------------------------------------------
# Authentication
#
# gee4r never ships an OAuth client of its own. It uses credentials created
# with Google's tools or with the user's own OAuth client:
#
# 1. a credentials file given explicitly (or in GEE4R_CREDENTIALS);
# 2. GOOGLE_APPLICATION_CREDENTIALS;
# 3. the gee4r cache, written by gee_auth(client = ...);
# 4. the Earth Engine Python client's credentials file, when it contains its
#    own OAuth client (notebook or gcloud modes);
# 5. gcloud application default credentials
#    (`gcloud auth application-default login`).
#
# Supported formats: "authorized_user" (refresh token) and "service_account"
# (private key, signed JWT).
# -----------------------------------------------------------------------------

.google_token_url <- "https://oauth2.googleapis.com/token"
.google_auth_url <- "https://accounts.google.com/o/oauth2/v2/auth"

#' OAuth scopes requested by gee4r
#'
#' @param drive Logical. Add the read-only Google Drive scope, needed to
#'   download exports from Drive with [gee_task_download()]?
#' @returns A character vector with the Earth Engine and Cloud Platform scopes
#'   (and the Drive scope with `drive = TRUE`).
#' @family authentication
#' @export
#' @examples
#' gee_scopes()
gee_scopes <- function(drive = FALSE) {
  assert_flag(drive)
  c(
    "https://www.googleapis.com/auth/earthengine",
    "https://www.googleapis.com/auth/cloud-platform",
    if (drive) "https://www.googleapis.com/auth/drive.readonly"
  )
}

#' Authenticate with Google Earth Engine
#'
#' Finds credentials to access Earth Engine. You usually do not need to call
#' this function: [gee_initialize()] calls it. Credentials are searched in
#' this order:
#'
#' 1. `credentials`, or the file in the `GEE4R_CREDENTIALS` environment
#'    variable;
#' 2. the file in `GOOGLE_APPLICATION_CREDENTIALS` (e.g. a service account
#'    key);
#' 3. credentials saved by a previous `gee_auth(client = ...)`;
#' 4. the credentials of the Earth Engine Python client
#'    (`~/.config/earthengine/credentials`, under your user folder on Windows),
#'    when they include their OAuth client (created with
#'    `earthengine authenticate` in `gcloud` or `notebook` mode);
#' 5. gcloud application default credentials.
#'
#' The simplest way to get credentials on a computer is the
#' [gcloud CLI](https://cloud.google.com/sdk/docs/install):
#'
#' ```
#' gcloud auth application-default login --scopes=https://www.googleapis.com/auth/earthengine,https://www.googleapis.com/auth/cloud-platform
#' ```
#'
#' Without gcloud, create an OAuth client of type "Desktop app" in your Google
#' Cloud project, download its JSON file and call
#' `gee_auth(client = "client_secret.json")`: a browser window opens to log
#' in, and the credentials are saved for future sessions.
#'
#' On servers and in CI, use a service account key with
#' `gee_auth(credentials = "key.json")` or `GOOGLE_APPLICATION_CREDENTIALS`.
#'
#' @param credentials Optional path to a credentials file (service account key
#'   or `authorized_user` credentials), or the parsed content as a list.
#' @param client Optional path to an OAuth client JSON file (type "Desktop
#'   app") to log in with the browser.
#' @param scopes OAuth scopes. Defaults to [gee_scopes()].
#' @param cache Logical. When logging in with `client`, save the credentials
#'   for future sessions (in `tools::R_user_dir("gee4r", "config")`)?
#' @param quiet Logical. Suppress messages?
#'
#' @returns Invisibly, a list describing the credentials (type, source and,
#'   for service accounts, the account e-mail).
#' @family authentication
#' @export
#' @examplesIf interactive()
#' gee_auth()
gee_auth <- function(credentials = NULL, client = NULL, scopes = gee_scopes(), cache = TRUE,
                     quiet = NULL) {
  assert_character(scopes)
  assert_flag(cache)
  quiet <- gee_quiet(quiet)
  if (!is.null(client)) {
    creds <- auth_browser(client, scopes = scopes, cache = cache)
  } else {
    creds <- find_credentials(credentials)
  }
  creds$scopes <- creds$scopes %||% scopes
  set_credentials(creds)
  if (!quiet) {
    cli::cli_alert_success(
      "Using {creds$type} credentials from {.path {creds$source}}."
    )
  }
  invisible(credentials_summary(creds))
}

#' Forget the current credentials
#'
#' Clears the credentials, token and project of the session.
#'
#' @param clear_cache Logical. Also delete the credentials saved by
#'   `gee_auth(client = ...)`?
#'
#' @returns `NULL`, invisibly.
#' @family authentication
#' @export
#' @examples
#' gee_deauth()
gee_deauth <- function(clear_cache = FALSE) {
  assert_flag(clear_cache)
  for (v in c("auth", "token", "project", "initialized", "live_algorithms")) {
    if (exists(v, envir = .gee_env, inherits = FALSE)) rm(list = v, envir = .gee_env)
  }
  if (clear_cache && file.exists(cache_path())) unlink(cache_path())
  invisible(NULL)
}

#' @keywords internal
#' @noRd
set_credentials <- function(creds) {
  # `[[` avoids partial matching of `token` with `token_uri`.
  .gee_env$token <- creds[["token"]]
  creds[["token"]] <- NULL
  .gee_env$auth <- creds
  invisible(creds)
}

#' @keywords internal
#' @noRd
credentials_summary <- function(creds) {
  out <- list(type = creds$type, source = creds$source)
  out$account <- creds$client_email
  out
}

#' Path of the gee4r credentials cache
#' @keywords internal
#' @noRd
cache_path <- function() {
  file.path(tools::R_user_dir("gee4r", "config"), "credentials.json")
}

#' Candidate credential files, in search order
#' @keywords internal
#' @noRd
credential_candidates <- function(os = .Platform$OS.type) {
  gcloud_dir <- Sys.getenv("CLOUDSDK_CONFIG")
  if (!nzchar(gcloud_dir)) {
    gcloud_dir <- if (os == "windows") {
      file.path(Sys.getenv("APPDATA"), "gcloud")
    } else {
      file.path(home_dir(os), ".config", "gcloud")
    }
  }
  c(
    env_gee4r = Sys.getenv("GEE4R_CREDENTIALS"),
    env_google = Sys.getenv("GOOGLE_APPLICATION_CREDENTIALS"),
    cache = cache_path(),
    earthengine = file.path(home_dir(os), ".config", "earthengine", "credentials"),
    gcloud = file.path(gcloud_dir, "application_default_credentials.json")
  )
}

#' Home folder as Python and gcloud see it
#'
#' On Windows, R's `~` is `R_USER` (usually Documents), but the Python
#' Earth Engine client writes its credentials under `USERPROFILE`.
#' @keywords internal
#' @noRd
home_dir <- function(os = .Platform$OS.type) {
  home <- Sys.getenv(if (os == "windows") "USERPROFILE" else "HOME")
  if (nzchar(home)) home else path.expand("~")
}

#' Find and parse the first usable credentials
#' @keywords internal
#' @noRd
find_credentials <- function(credentials = NULL, call = rlang::caller_env()) {
  if (!is.null(credentials)) {
    if (is.list(credentials)) {
      creds <- parse_credentials(credentials, source = "<list>")
    } else {
      assert_string(credentials, call = call)
      if (!file.exists(credentials)) {
        cli::cli_abort("Credentials file {.path {credentials}} does not exist.", call = call)
      }
      creds <- parse_credentials(read_json_file(credentials), source = credentials)
    }
    if (!is.null(creds$problem)) {
      cli::cli_abort(c("Cannot use the credentials in {.path {creds$source}}.", "x" = creds$problem), call = call)
    }
    return(creds)
  }

  problems <- character()
  for (path in credential_candidates()) {
    if (!nzchar(path) || !file.exists(path)) next
    content <- tryCatch(read_json_file(path), error = function(e) NULL)
    if (is.null(content)) {
      problems <- c(problems, paste0(path, ": not a valid JSON file."))
      next
    }
    creds <- parse_credentials(content, source = path)
    if (is.null(creds$problem)) return(creds)
    problems <- c(problems, paste0(path, ": ", creds$problem))
  }

  cli::cli_abort(
    c(
      "No usable Earth Engine credentials found.",
      stats::setNames(problems, rep("!", length(problems))),
      "i" = "Log in with the gcloud CLI:",
      " " = "{.code gcloud auth application-default login --scopes={paste(gee_scopes(), collapse = ',')}}",
      "i" = "Or use your own OAuth client: {.code gee_auth(client = \"client_secret.json\")}.",
      "i" = "Or a service account key: {.code gee_auth(credentials = \"key.json\")}."
    ),
    call = call
  )
}

#' @keywords internal
#' @noRd
read_json_file <- function(path) {
  jsonlite::read_json(path, simplifyVector = FALSE)
}

#' Parse credentials; returns a list with `problem` set when unusable
#' @keywords internal
#' @noRd
parse_credentials <- function(x, source) {
  if (!is.null(x$token_uri) && !is_https_url(x$token_uri)) {
    return(list(source = source, problem = "`token_uri` must be an https URL."))
  }
  type <- x$type %||% (if (!is.null(x$refresh_token)) "authorized_user" else "unknown")
  if (identical(type, "service_account")) {
    if (is.null(x$client_email) || is.null(x$private_key)) {
      return(list(source = source, problem = "service account key without `client_email` or `private_key`."))
    }
    return(list(
      type = "service_account",
      source = source,
      client_email = x$client_email,
      private_key = x$private_key,
      token_uri = x$token_uri %||% .google_token_url,
      project = x$project_id
    ))
  }
  if (identical(type, "authorized_user")) {
    if (is.null(x$refresh_token)) {
      return(list(source = source, problem = "no `refresh_token`."))
    }
    if (is.null(x$client_id) || is.null(x$client_secret)) {
      return(list(
        source = source,
        problem = paste(
          "created by the Python client's localhost login, which only works with that client.",
          "Run `earthengine authenticate --auth_mode=gcloud` or use another method."
        )
      ))
    }
    scopes <- x$scopes
    if (is.character(scopes) && length(scopes) == 1) scopes <- strsplit(scopes, " ", fixed = TRUE)[[1]]
    return(list(
      type = "authorized_user",
      source = source,
      client_id = x$client_id,
      client_secret = x$client_secret,
      refresh_token = x$refresh_token,
      token_uri = x$token_uri %||% .google_token_url,
      project = x$quota_project_id %||% x$project,
      scopes = if (is.null(scopes)) NULL else unlist(scopes)
    ))
  }
  list(source = source, problem = paste0("unsupported credentials type `", type, "`."))
}

#' Log in with the browser using the user's own OAuth client
#' @keywords internal
#' @noRd
auth_browser <- function(client, scopes, cache, call = rlang::caller_env()) {
  assert_string(client, call = call)
  if (!file.exists(client)) {
    cli::cli_abort("OAuth client file {.path {client}} does not exist.", call = call)
  }
  info <- read_json_file(client)
  inst <- info$installed %||% info$web %||% info
  if (is.null(inst$client_id) || is.null(inst$client_secret)) {
    cli::cli_abort("{.path {client}} is not an OAuth client file (no `client_id`/`client_secret`).", call = call)
  }
  if (!is.null(inst$token_uri) && !is_https_url(inst$token_uri)) {
    cli::cli_abort("The `token_uri` of {.path {client}} must be an https URL.", call = call)
  }
  oauth_client <- httr2::oauth_client(
    id = inst$client_id,
    secret = inst$client_secret,
    token_url = inst$token_uri %||% .google_token_url,
    name = "gee4r"
  )
  token <- httr2::oauth_flow_auth_code(
    oauth_client,
    auth_url = .google_auth_url,
    scope = paste(scopes, collapse = " "),
    pkce = TRUE,
    auth_params = list(access_type = "offline", prompt = "consent")
  )
  if (is.null(token$refresh_token)) {
    cli::cli_abort("Google did not return a refresh token.", call = call)
  }
  stored <- list(
    type = "authorized_user",
    client_id = inst$client_id,
    client_secret = inst$client_secret,
    refresh_token = token$refresh_token,
    scopes = as.list(scopes),
    project = inst$project_id
  )
  source <- "<browser login>"
  if (cache) {
    path <- cache_path()
    # Owner-only from the start: the file holds a refresh token.
    old_umask <- Sys.umask("077")
    on.exit(Sys.umask(old_umask), add = TRUE)
    dir.create(dirname(path), recursive = TRUE, showWarnings = FALSE, mode = "0700")
    writeLines(to_json(stored, pretty = TRUE), path)
    Sys.chmod(path, "0600")
    source <- path
  }
  creds <- parse_credentials(stored, source = source)
  creds$token <- list(
    access_token = token$access_token,
    expires_at = token$expires_at %||% (unclass(Sys.time()) + 3000)
  )
  creds
}

#' A valid access token, refreshed when it expires in less than a minute
#' @keywords internal
#' @noRd
gee_token <- function(call = rlang::caller_env()) {
  tok <- .gee_env$token
  if (!is.null(tok) && tok$expires_at - 60 > unclass(Sys.time())) {
    return(tok$access_token)
  }
  creds <- .gee_env$auth
  if (is.null(creds)) {
    cli::cli_abort("Not authenticated. Call {.fn gee_initialize} first.", call = call)
  }
  tok <- fetch_token(creds)
  .gee_env$token <- tok
  tok$access_token
}

#' Request a new access token
#' @keywords internal
#' @noRd
fetch_token <- function(creds) {
  now <- unclass(Sys.time())
  if (identical(creds$type, "service_account")) {
    req <- httr2::request(creds$token_uri) |>
      httr2::req_body_form(
        grant_type = "urn:ietf:params:oauth:grant-type:jwt-bearer",
        assertion = service_account_jwt(creds, now)
      )
  } else {
    req <- httr2::request(creds$token_uri) |>
      httr2::req_body_form(
        grant_type = "refresh_token",
        client_id = creds$client_id,
        client_secret = creds$client_secret,
        refresh_token = creds$refresh_token
      )
  }
  resp <- req |>
    httr2::req_user_agent(gee_user_agent()) |>
    httr2::req_error(body = token_error_body) |>
    httr2::req_perform() |>
    httr2::resp_body_json()
  list(access_token = resp$access_token, expires_at = now + (resp$expires_in %||% 3600))
}

#' Signed JWT assertion for a service account (RS256)
#' @keywords internal
#' @noRd
service_account_jwt <- function(creds, now = unclass(Sys.time())) {
  b64url <- function(x) {
    if (is.character(x)) x <- charToRaw(x)
    s <- openssl::base64_encode(x, linebreaks = FALSE)
    gsub("=+$", "", chartr("+/", "-_", s))
  }
  header <- list(alg = "RS256", typ = "JWT")
  claim <- list(
    iss = creds$client_email,
    scope = paste(creds$scopes %||% gee_scopes(), collapse = " "),
    aud = creds$token_uri,
    iat = floor(now),
    exp = floor(now) + 3600
  )
  unsigned <- paste(b64url(as.character(to_json(header))), b64url(as.character(to_json(claim))), sep = ".")
  key <- openssl::read_key(creds$private_key)
  sig <- openssl::signature_create(charToRaw(unsigned), hash = openssl::sha256, key = key)
  paste(unsigned, b64url(sig), sep = ".")
}

#' @keywords internal
#' @noRd
token_error_body <- function(resp) {
  b <- tryCatch(httr2::resp_body_json(resp), error = function(e) NULL)
  msg <- b$error_description %||% b$error %||% NULL
  c(
    if (is.character(msg)) msg,
    "i" = "The credentials could not be refreshed. Log in again (see {.fn gee_auth})."
  )
}
