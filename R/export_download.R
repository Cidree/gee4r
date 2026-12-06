# -----------------------------------------------------------------------------
# Downloading the files written by export tasks (Google Drive, Cloud Storage)
# -----------------------------------------------------------------------------

#' Download the files of an export task
#'
#' Downloads the files that a completed export task wrote to Google Drive or
#' Cloud Storage (see [gee_export_image_to_drive()],
#' [gee_export_table_to_gcs()], ...). Large images are split by Earth Engine
#' into several GeoTIFF tiles (`prefix-0000000000-0000000000.tif`, ...); all of
#' them are downloaded. Read them with `terra::rast()` (or `terra::vrt()` for
#' several tiles) and tables with `sf::read_sf()`.
#'
#' Files are found by listing the destination: the Drive folder the task
#' wrote to (given by the task), or the bucket, keeping the files whose name
#' starts with the file name prefix and that were created after the task was.
#' For tasks started in this session the prefix is known; for tasks given by
#' id, it defaults to the task description, which is also the default prefix
#' of the export functions.
#'
#' @section Credentials:
#' Cloud Storage downloads use the same credentials as Earth Engine (the
#' `cloud-platform` scope).
#'
#' Google Drive needs the Drive scope
#' (`https://www.googleapis.com/auth/drive.readonly`), which is not requested
#' by default, and the Google Drive API enabled in your Cloud project. Google
#' does not let the gcloud CLI request Drive scopes ("This app is blocked"),
#' so log in with an OAuth client of your own:
#'
#' 1. In the Google Cloud console of your project, enable the Google Drive
#'    API.
#' 2. In "Google Auth Platform", set up the consent screen (audience
#'    "External", publishing status "Testing") and add your account as a test
#'    user.
#' 3. Create a client of type "Desktop app" and download its JSON file.
#' 4. Log in once:
#'    `gee_auth(client = "client_secret.json", scopes = gee_scopes(drive = TRUE))`.
#'    The credentials are saved and used by [gee_initialize()] in later
#'    sessions.
#'
#' Google warns that the app is not verified: it is your own client, so
#' continue. While the client is in "Testing", Google expires its logins after
#' 7 days; log in again then.
#'
#' gcloud also accepts your own client:
#' `gcloud auth application-default login --client-id-file=client_secret.json --scopes=https://www.googleapis.com/auth/cloud-platform,https://www.googleapis.com/auth/drive.readonly`.
#'
#' @inheritParams gee_task
#' @param path Directory to write the files to. Created if it does not exist.
#' @param prefix File name prefix of the exported files. Defaults to the
#'   prefix of the export (for tasks started in this session) or the task
#'   description.
#' @param overwrite Logical. Overwrite existing local files?
#' @param wait Logical. Wait for the task to finish first (with
#'   [gee_task_wait()])? When `FALSE`, a task that has not completed is an
#'   error.
#' @param quiet Logical. Suppress progress messages? Defaults to the
#'   `gee4r.quiet` option.
#'
#' @returns A character vector with the paths of the downloaded files.
#' @family export
#' @export
#' @examplesIf gee_is_initialized()
#' task <- gee_image("USGS/SRTMGL1_003") |>
#'   gee_export_image_to_gcs(
#'     bucket = "my-bucket",
#'     description = "dem_madrid",
#'     region = c(-4, 40, -3.5, 40.5),
#'     scale = 90
#'   )
#' files <- gee_task_download(task, path = tempdir())
#' terra::rast(files)
gee_task_download <- function(task, path = ".", prefix = NULL, overwrite = FALSE, wait = TRUE,
                              quiet = NULL) {
  assert_string(path)
  assert_string(prefix, null_ok = TRUE)
  assert_flag(overwrite)
  assert_flag(wait)
  quiet <- gee_quiet(quiet)
  destination <- if (inherits(task, "gee_task")) task$destination
  status <- if (wait) {
    gee_task_wait(task, quiet = quiet)
  } else {
    gee_task_status(task)
  }
  if (!identical(status$state, "COMPLETED")) {
    cli::cli_abort(
      c(
        "Task {.val {status$description}} has not completed (state: {status$state}).",
        "i" = "Wait for it with {.fn gee_task_wait} or use {.code wait = TRUE}."
      ),
      call = NULL
    )
  }
  destination <- task_destination(status, destination)
  prefix <- prefix %||% destination$prefix %||% status$description
  files <- switch(destination$type,
    drive = drive_list_files(destination$folder_id),
    gcs = gcs_list_files(destination$bucket, prefix)
  )
  files <- select_export_files(files, prefix, status$created)
  if (nrow(files) == 0) {
    cli::cli_abort(
      c(
        "No files starting with {.val {basename(prefix)}} found for task {.val {status$description}}.",
        "i" = "If you exported with another file name prefix, pass it as {.arg prefix}."
      ),
      call = NULL
    )
  }

  dir.create(path, recursive = TRUE, showWarnings = FALSE)
  dest <- file.path(path, basename(files$name))
  exists <- file.exists(dest)
  if (any(exists) && !overwrite) {
    cli::cli_abort(
      c(
        "{cli::qty(sum(exists))}File{?s} {.file {dest[exists]}} already exist{?s/}.",
        "i" = "Use {.code overwrite = TRUE} to replace {cli::qty(sum(exists))}{?it/them}."
      ),
      call = NULL
    )
  }
  if (!quiet) {
    cli::cli_inform("Downloading {nrow(files)} file{?s} ({format_bytes(sum(files$size))}) to {.path {path}}.")
  }
  for (i in seq_len(nrow(files))) {
    # `alt=media` is part of the URL: httr2::req_url_query() would decode the
    # `%2F` of object names with slashes.
    req <- switch(destination$type,
      drive = drive_request(paste0("files/", url_encode(files$id[i]), "?alt=media")),
      gcs = gcs_request(paste0(
        "b/", url_encode(destination$bucket), "/o/", url_encode(files$name[i]), "?alt=media"
      ))
    )
    tmp <- paste0(dest[i], ".part")
    resp <- httr2::req_perform(req, path = tmp)
    if (!file.exists(tmp)) writeBin(httr2::resp_body_raw(resp), tmp)
    file.rename(tmp, dest[i])
  }
  dest
}

#' Where a completed task wrote its files
#'
#' Uses the destination recorded when the export was started in this session,
#' and the destination URIs reported by the server otherwise.
#' @keywords internal
#' @noRd
task_destination <- function(status, destination = NULL, call = rlang::caller_env()) {
  uris <- status$destination_uris
  if (identical(destination$type, "asset") || any(grepl("[?&]asset=", uris))) {
    cli::cli_abort(
      c(
        "Task {.val {status$description}} exported to an Earth Engine asset, not to files.",
        "i" = "Open the asset with {.fn gee_image} or {.fn gee_feature_collection}."
      ),
      call = call
    )
  }
  drive <- regmatches(uris, regexpr("(?<=#folders/)[A-Za-z0-9_-]+", uris, perl = TRUE))
  if (length(drive) > 0) {
    return(list(type = "drive", folder_id = drive[[1]], prefix = destination$prefix))
  }
  if (identical(destination$type, "gcs")) return(destination)
  gcs <- regmatches(uris, regexpr("(?<=storage/browser/|^gs://)[^?#]+", uris, perl = TRUE))
  if (length(gcs) > 0) {
    parts <- strsplit(gcs[[1]], "/", fixed = TRUE)[[1]]
    return(list(type = "gcs", bucket = parts[[1]], prefix = NULL))
  }
  cli::cli_abort(
    c(
      "Cannot tell where task {.val {status$description}} wrote its files.",
      "i" = "Destination: {.val {uris}}."
    ),
    call = call
  )
}

#' Keep the files written by an export
#'
#' Earth Engine names them `<prefix>.<ext>` or `<prefix>-<tile>.<ext>`; files
#' with the same names from older exports are dropped by creation time.
#' @keywords internal
#' @noRd
select_export_files <- function(files, prefix, created) {
  rest <- substring(files$name, nchar(prefix) + 1)
  keep <- startsWith(files$name, prefix) & grepl("^(\\.|-[0-9])", rest)
  if (!is.na(created)) {
    # Allow for small clock differences between services.
    keep <- keep & !is.na(files$created) & files$created >= created - 60
  }
  files[keep, , drop = FALSE]
}

#' @keywords internal
#' @noRd
files_data_frame <- function(name = character(0), size = numeric(0), created = character(0),
                             id = character(0)) {
  data.frame(
    id = id,
    name = name,
    size = size,
    created = parse_timestamp_vec(created),
    stringsAsFactors = FALSE
  )
}

#' @keywords internal
#' @noRd
parse_timestamp_vec <- function(x) {
  out <- as.POSIXct(sub("Z$", "", x), format = "%Y-%m-%dT%H:%M:%OS", tz = "UTC")
  if (length(out) == 0) out <- as.POSIXct(numeric(0), origin = "1970-01-01", tz = "UTC")
  out
}

#' @keywords internal
#' @noRd
url_encode <- function(x) {
  utils::URLencode(x, reserved = TRUE)
}

#' @keywords internal
#' @noRd
format_bytes <- function(x) {
  x <- sum(x, na.rm = TRUE)
  units <- c("B", "kB", "MB", "GB", "TB")
  i <- if (x > 0) min(floor(log(x, 1000)), length(units) - 1) else 0
  paste(format(round(x / 1000^i, 1), nsmall = 0), units[i + 1])
}

# -- Google Drive ----------------------------------------------------------------

#' Authenticated request to the Drive API v3
#' @keywords internal
#' @noRd
drive_request <- function(path, call = rlang::caller_env()) {
  google_request(
    paste0(gee_url_option("drive_url", "https://www.googleapis.com/drive/v3", call = call), "/", path),
    api = "Google Drive",
    call = call
  )
}

#' Files in a Drive folder
#' @keywords internal
#' @noRd
drive_list_files <- function(folder_id) {
  out <- list()
  token <- NULL
  repeat {
    query <- list(
      q = sprintf("'%s' in parents and trashed = false", folder_id),
      fields = "nextPageToken,files(id,name,size,createdTime)",
      pageSize = 1000,
      supportsAllDrives = "true",
      includeItemsFromAllDrives = "true"
    )
    query$pageToken <- token
    page <- drive_request("files") |>
      httr2::req_url_query(!!!query) |>
      gee_perform_json()
    out <- c(out, page$files %||% list())
    token <- page$nextPageToken
    if (is.null(token)) break
  }
  files_data_frame(
    id = vapply(out, function(f) f$id, character(1)),
    name = vapply(out, function(f) f$name, character(1)),
    size = vapply(out, function(f) as.numeric(f$size %||% NA), numeric(1)),
    created = vapply(out, function(f) f$createdTime %||% NA_character_, character(1))
  )
}

# -- Cloud Storage ---------------------------------------------------------------

#' Authenticated request to the Cloud Storage JSON API
#' @keywords internal
#' @noRd
gcs_request <- function(path, call = rlang::caller_env()) {
  google_request(
    paste0(gee_url_option("storage_url", "https://storage.googleapis.com/storage/v1", call = call), "/", path),
    api = "Cloud Storage",
    call = call
  )
}

#' Objects of a bucket whose name starts with a prefix
#' @keywords internal
#' @noRd
gcs_list_files <- function(bucket, prefix) {
  out <- list()
  token <- NULL
  repeat {
    query <- list(prefix = prefix, fields = "nextPageToken,items(name,size,timeCreated)")
    query$pageToken <- token
    page <- gcs_request(paste0("b/", url_encode(bucket), "/o")) |>
      httr2::req_url_query(!!!query) |>
      gee_perform_json()
    out <- c(out, page$items %||% list())
    token <- page$nextPageToken
    if (is.null(token)) break
  }
  files_data_frame(
    id = vapply(out, function(f) f$name, character(1)),
    name = vapply(out, function(f) f$name, character(1)),
    size = vapply(out, function(f) as.numeric(f$size %||% NA), numeric(1)),
    created = vapply(out, function(f) f$timeCreated %||% NA_character_, character(1))
  )
}

# -- Shared ----------------------------------------------------------------------

#' Authenticated request to a Google API other than Earth Engine
#'
#' Billed to the Earth Engine project (`x-goog-user-project`), so the API must
#' be enabled there.
#' @keywords internal
#' @noRd
google_request <- function(url, api, call = rlang::caller_env()) {
  project <- gee_project(call = call)
  httr2::request(url) |>
    httr2::req_auth_bearer_token(gee_token(call = call)) |>
    httr2::req_headers(`x-goog-user-project` = project) |>
    httr2::req_user_agent(gee_user_agent()) |>
    httr2::req_retry(
      max_tries = 5,
      is_transient = function(resp) httr2::resp_status(resp) %in% c(429, 500, 503)
    ) |>
    httr2::req_error(body = function(resp) google_error_body(resp, api))
}

#' Error message from Drive or Cloud Storage, with hints for missing scopes
#' and disabled APIs
#' @keywords internal
#' @noRd
google_error_body <- function(resp, api) {
  b <- tryCatch(httr2::resp_body_json(resp), error = function(e) NULL)
  msg <- b$error$message
  reasons <- unlist(lapply(b$error$details %||% list(), function(d) d$reason))
  reasons <- c(reasons, unlist(lapply(b$error$errors %||% list(), function(e) e$reason)))
  hint <- if (any(grepl("SCOPE_INSUFFICIENT|insufficientPermissions", reasons)) ||
    grepl("insufficient authentication scopes", msg %||% "")) {
    if (api == "Google Drive") {
      c(
        "i" = "Downloading from Google Drive needs the Drive scope. Google blocks it for the gcloud CLI, so log in with your own OAuth client (Desktop app):",
        " " = 'gee_auth(client = "client_secret.json", scopes = gee_scopes(drive = TRUE))',
        "i" = "See the Credentials section of `?gee_task_download`."
      )
    } else {
      c("i" = "Your credentials need the cloud-platform scope (see `gee_scopes()`).")
    }
  } else if (any(grepl("SERVICE_DISABLED|accessNotConfigured", reasons))) {
    c("i" = sprintf(
      "Enable the %s API in project '%s' in the Google Cloud console.",
      api, gee_project()
    ))
  }
  c(if (is.character(msg)) msg, hint)
}
