# -----------------------------------------------------------------------------
# Asset management (projects.assets), as `ee.data.listAssets()`,
# `ee.data.copyAsset()`, ... in the Python client.
# -----------------------------------------------------------------------------

.asset_types <- c(
  FOLDER = "Folder", IMAGE = "Image", IMAGE_COLLECTION = "ImageCollection",
  TABLE = "Table", CLASSIFIER = "Classifier", FEATURE_VIEW = "FeatureView",
  TYPE_UNSPECIFIED = "Unknown"
)

#' List Earth Engine assets
#'
#' Lists the assets in a folder or image collection, as a data frame. Asset
#' ids can be full names (`"projects/my-project/assets/folder/image"`),
#' legacy ids (`"users/me/image"`) or ids relative to the assets of the
#' current project (`"folder/image"`).
#'
#' @param parent Folder or image collection to list. By default, the root
#'   folder of the current project.
#' @param recursive Logical. Also list the contents of subfolders? Image
#'   collections are listed only when `type` includes `"Image"`.
#' @param type Optional character vector: keep only these asset types
#'   (`"Folder"`, `"Image"`, `"ImageCollection"`, `"Table"`, `"Classifier"`,
#'   `"FeatureView"`).
#' @param filter Optional filter applied by Earth Engine to the images of a
#'   collection, e.g.
#'   `'properties.cloud < 10 AND startTime >= "2024-01-01T00:00:00Z"'`
#'   (see <https://google.aip.dev/160>).
#' @param size Logical. Fetch the size of every asset? This needs one request
#'   per asset.
#' @param n Maximum number of assets to return.
#'
#' @returns A data frame with columns `id`, `type`, `updated`, `start_time`,
#'   `end_time` and `size_bytes` (`NA` unless `size = TRUE`; folders and
#'   collections have no size of their own).
#' @family assets
#' @export
#' @examplesIf gee_is_initialized()
#' gee_asset_list()
#' gee_asset_list("my_folder", recursive = TRUE, size = TRUE)
gee_asset_list <- function(parent = NULL, recursive = FALSE, type = NULL, filter = NULL,
                           size = FALSE, n = Inf) {
  assert_string(parent, null_ok = TRUE)
  assert_flag(recursive)
  assert_character(type, null_ok = TRUE)
  assert_string(filter, null_ok = TRUE)
  assert_flag(size)
  assert_number(n, positive = TRUE)
  if (!is.null(type)) type <- asset_type_arg(type)
  parent <- if (is.null(parent)) asset_root() else asset_name(parent)

  out <- list()
  queue <- parent
  while (length(queue) > 0 && length(out) < n) {
    current <- queue[[1]]
    queue <- queue[-1]
    children <- list_children(current, filter = filter)
    for (a in children) {
      t <- asset_type(a$type)
      if (is.null(type) || t %in% type) out <- c(out, list(a))
      if (recursive && (t == "Folder" || (t == "ImageCollection" && "Image" %in% type))) {
        queue <- c(queue, a$name)
      }
    }
  }
  if (length(out) > n) out <- out[seq_len(n)]
  df <- assets_data_frame(out)
  if (size && nrow(df) > 0) df$size_bytes <- asset_sizes(df$id)
  df
}

#' Metadata of an Earth Engine asset
#'
#' `gee_asset_info()` returns the metadata of an asset (type, properties,
#' bands, dates, size, ...), printed as a tree like [gee_get_info()].
#' `gee_asset_exists()` checks whether an asset exists.
#'
#' @param id Asset id (see [gee_asset_list()]). Datasets of the public
#'   catalog are under `"projects/earthengine-public/assets/"`.
#'
#' @returns `gee_asset_info()`: a list with class `gee_info`.
#'   `gee_asset_exists()`: `TRUE` or `FALSE`.
#' @family assets
#' @export
#' @examplesIf gee_is_initialized()
#' gee_asset_info("projects/earthengine-public/assets/USGS/SRTMGL1_003")
#' gee_asset_exists("my_folder/my_image")
gee_asset_info <- function(id) {
  assert_string(id)
  info <- get_asset(asset_name(id))
  info$type <- asset_type(info$type)
  if (!is.null(info$sizeBytes)) info$sizeBytes <- as.numeric(info$sizeBytes)
  new_gee_info(info)
}

#' @rdname gee_asset_info
#' @export
gee_asset_exists <- function(id) {
  assert_string(id)
  resp <- gee_request_resource(asset_name(id)) |>
    httr2::req_error(is_error = function(resp) FALSE) |>
    httr2::req_perform()
  status <- httr2::resp_status(resp)
  if (status == 404) return(FALSE)
  if (status >= 400) {
    cli::cli_abort(c("Could not check asset {.val {id}}.", gee_error_body(resp)), call = NULL)
  }
  TRUE
}

#' Create asset folders and image collections
#'
#' @param id Asset id of the new folder or collection (see
#'   [gee_asset_list()]).
#' @param parents Logical. Create missing parent folders too?
#' @param properties Optional named list of properties of the collection.
#'
#' @returns The full asset name, invisibly.
#' @family assets
#' @export
#' @examplesIf gee_is_initialized()
#' gee_asset_create_folder("results/2024", parents = TRUE)
#' gee_asset_create_collection("results/2024/ndvi", properties = list(source = "Sentinel-2"))
gee_asset_create_folder <- function(id, parents = FALSE) {
  assert_string(id)
  assert_flag(parents)
  create_asset(asset_name(id), "FOLDER", parents = parents)
}

#' @rdname gee_asset_create_folder
#' @export
gee_asset_create_collection <- function(id, properties = NULL, parents = FALSE) {
  assert_string(id)
  assert_flag(parents)
  assert_properties(properties, null_ok = TRUE)
  create_asset(asset_name(id), "IMAGE_COLLECTION", properties = properties, parents = parents)
}

#' Delete Earth Engine assets
#'
#' Deletes an asset. Folders and image collections that are not empty are
#' deleted with all their contents only with `recursive = TRUE`.
#'
#' Deleted assets cannot be recovered.
#'
#' @param id Asset id (see [gee_asset_list()]).
#' @param recursive Logical. Delete the contents of folders and image
#'   collections too?
#' @param quiet Logical. Suppress progress messages? Defaults to the
#'   `gee4r.quiet` option.
#'
#' @returns The names of the deleted assets, invisibly.
#' @family assets
#' @export
#' @examplesIf gee_is_initialized()
#' gee_asset_delete("results/2024", recursive = TRUE)
gee_asset_delete <- function(id, recursive = FALSE, quiet = NULL) {
  assert_string(id)
  assert_flag(recursive)
  quiet <- gee_quiet(quiet)
  name <- asset_name(id)
  if (is_asset_root(name)) {
    cli::cli_abort("Cannot delete the root folder {.val {name}}.", call = NULL)
  }
  type <- asset_type(get_asset(name)$type)
  targets <- name
  if (type %in% c("Folder", "ImageCollection")) {
    children <- gee_asset_list(name, recursive = TRUE, type = unname(.asset_types))
    if (nrow(children) > 0 && !recursive) {
      cli::cli_abort(
        c(
          "{.val {name}} is not empty ({nrow(children)} asset{?s}).",
          "i" = "Use {.code recursive = TRUE} to delete it with its contents."
        ),
        call = NULL
      )
    }
    # Deepest first, so that containers are empty when they are deleted.
    depth <- lengths(strsplit(children$id, "/", fixed = TRUE))
    targets <- c(children$id[order(depth, decreasing = TRUE)], name)
  }
  for (t in targets) {
    gee_request_resource(t, method = "DELETE") |> httr2::req_perform()
  }
  if (!quiet) {
    cli::cli_inform(c("v" = "Deleted {.val {name}}{if (length(targets) > 1) paste0(' and ', length(targets) - 1, ' asset(s) in it')}."))
  }
  invisible(targets)
}

#' Copy, move and rename Earth Engine assets
#'
#' `gee_asset_copy()` copies an asset and `gee_asset_move()` moves (renames)
#' it. Folders and image collections are copied or moved with their contents
#' only with `recursive = TRUE`.
#'
#' @param from Asset id of the source (see [gee_asset_list()]).
#' @param to Asset id of the destination.
#' @param overwrite Logical. Replace an existing destination?
#' @param recursive Logical. Copy or move the contents of folders and image
#'   collections?
#' @param quiet Logical. Suppress progress messages? Defaults to the
#'   `gee4r.quiet` option.
#'
#' @returns The full name of the destination, invisibly.
#' @family assets
#' @export
#' @examplesIf gee_is_initialized()
#' gee_asset_copy("results/ndvi", "backup/ndvi")
#' gee_asset_move("results/2024", "archive/2024", recursive = TRUE)
gee_asset_copy <- function(from, to, overwrite = FALSE, recursive = FALSE, quiet = NULL) {
  assert_string(from)
  assert_string(to)
  assert_flag(overwrite)
  assert_flag(recursive)
  transfer_asset(asset_name(from), asset_name(to), "copy", overwrite, recursive, gee_quiet(quiet))
}

#' @rdname gee_asset_copy
#' @export
gee_asset_move <- function(from, to, recursive = FALSE, quiet = NULL) {
  assert_string(from)
  assert_string(to)
  assert_flag(recursive)
  transfer_asset(asset_name(from), asset_name(to), "move", FALSE, recursive, gee_quiet(quiet))
}

#' Set the properties and dates of an Earth Engine asset
#'
#' Adds or changes the properties named in `properties`, and deletes those
#' set to `NULL`. Other properties are kept.
#'
#' @param id Asset id (see [gee_asset_list()]).
#' @param properties Named list of properties (numbers or strings). Use
#'   `NULL` values to delete properties, e.g. `list(old = NULL)`.
#' @param start_time,end_time Optional start and end times of the asset (as
#'   `system:time_start` and `system:time_end`): `Date`, `POSIXct` or a
#'   string such as `"2024-06-01"`.
#'
#' @returns The asset id, invisibly.
#' @family assets
#' @export
#' @examplesIf gee_is_initialized()
#' gee_asset_set_properties(
#'   "results/ndvi_2024",
#'   list(sensor = "Sentinel-2", version = 2, draft = NULL),
#'   start_time = "2024-06-01",
#'   end_time = "2024-09-01"
#' )
gee_asset_set_properties <- function(id, properties = list(), start_time = NULL, end_time = NULL) {
  assert_string(id)
  assert_properties(properties)
  paths <- character(0)
  asset <- list()
  if (length(properties) > 0) {
    paths <- sprintf("properties.\"%s\"", names(properties))
    # NULL values are kept in the list and sent as null (deletion).
    asset$properties <- properties
  }
  if (!is.null(start_time)) {
    paths <- c(paths, "start_time")
    asset$startTime <- rfc3339(start_time, "start_time")
  }
  if (!is.null(end_time)) {
    paths <- c(paths, "end_time")
    asset$endTime <- rfc3339(end_time, "end_time")
  }
  if (length(paths) == 0) {
    cli::cli_abort("Nothing to update: give {.arg properties}, {.arg start_time} or {.arg end_time}.", call = NULL)
  }
  body <- list(updateMask = list(paths = as.list(paths)), asset = asset)
  gee_request_resource(asset_name(id), body = body, method = "PATCH") |>
    gee_perform_json()
  invisible(id)
}

#' Who can read and write an Earth Engine asset
#'
#' `gee_asset_acl()` returns the access control list of an asset, and
#' `gee_asset_set_acl()` changes it. Members are given as `"user:email"`,
#' `"group:email"`, `"serviceAccount:email"` or `"domain:name"`; a bare
#' email is taken as a user.
#'
#' Assets in Cloud projects are also shared through the IAM roles of the
#' project, which these functions do not show or change.
#'
#' @param id Asset id (see [gee_asset_list()]).
#' @param readers,writers Optional character vectors of members that can
#'   read or write the asset. They replace the current readers or writers;
#'   use `character(0)` to remove them all. Owners are not changed.
#' @param all_users_can_read Optional logical. Can anyone read the asset
#'   (public)?
#'
#' @returns `gee_asset_acl()`: a list with `owners`, `writers`, `readers`
#'   (character vectors) and `all_users_can_read`. `gee_asset_set_acl()`:
#'   the new list, invisibly.
#' @family assets
#' @export
#' @examplesIf gee_is_initialized()
#' gee_asset_acl("results/ndvi_2024")
#' gee_asset_set_acl("results/ndvi_2024", readers = "colleague@example.com")
gee_asset_acl <- function(id) {
  assert_string(id)
  policy_to_acl(get_iam_policy(asset_name(id)))
}

#' @rdname gee_asset_acl
#' @export
gee_asset_set_acl <- function(id, readers = NULL, writers = NULL, all_users_can_read = NULL) {
  assert_string(id)
  if (!is.null(readers) && !is.character(readers)) {
    cli::cli_abort("{.arg readers} must be a character vector.", call = NULL)
  }
  if (!is.null(writers) && !is.character(writers)) {
    cli::cli_abort("{.arg writers} must be a character vector.", call = NULL)
  }
  assert_flag(all_users_can_read, null_ok = TRUE)
  if (is.null(readers) && is.null(writers) && is.null(all_users_can_read)) {
    cli::cli_abort("Nothing to change: give {.arg readers}, {.arg writers} or {.arg all_users_can_read}.", call = NULL)
  }
  name <- asset_name(id)
  policy <- get_iam_policy(name)
  acl <- policy_to_acl(policy)
  if (!is.null(readers)) acl$readers <- member_names(readers)
  if (!is.null(writers)) acl$writers <- member_names(writers)
  if (!is.null(all_users_can_read)) acl$all_users_can_read <- all_users_can_read
  new_policy <- acl_to_policy(acl)
  # Keep bindings of other roles (and conditional ones) untouched.
  managed <- c("roles/owner", "roles/editor", "roles/viewer")
  others <- Filter(function(b) !(b$role %in% managed) || !is.null(b$condition), policy$bindings %||% list())
  if (length(others) > 0) new_policy$bindings <- c(new_policy$bindings, others)
  if (!is.null(policy$etag)) new_policy$etag <- policy$etag
  res <- gee_request_resource(paste0(name, ":setIamPolicy"), body = list(policy = new_policy)) |>
    gee_perform_json()
  invisible(policy_to_acl(res))
}

#' Asset quota of the current project
#'
#' @param root Optional root folder (`"projects/my-project/assets"` or
#'   `"users/me"`). By default, the assets of the current project.
#'
#' @returns A data frame with the `usage` and `limit` of the number of assets
#'   and of their total size in bytes, and the used fraction.
#' @family assets
#' @export
#' @examplesIf gee_is_initialized()
#' gee_asset_quota()
gee_asset_quota <- function(root = NULL) {
  assert_string(root, null_ok = TRUE)
  name <- if (is.null(root)) asset_root() else asset_name(root)
  info <- get_asset(name)
  q <- info$quota
  if (is.null(q)) {
    cli::cli_abort("{.val {name}} is not a root folder.", call = NULL)
  }
  num <- function(x) as.numeric(x %||% 0)
  usage <- c(num(q$assetCount), num(q$sizeBytes))
  limit <- c(num(q$maxAssets %||% q$maxAssetCount), num(q$maxSizeBytes))
  data.frame(
    quota = c("asset_count", "size_bytes"),
    usage = usage,
    limit = limit,
    used = ifelse(limit > 0, usage / limit, NA_real_),
    stringsAsFactors = FALSE
  )
}

# -- Internals -----------------------------------------------------------------

#' Root folder of the current project's assets
#' @keywords internal
#' @noRd
asset_root <- function(call = rlang::caller_env()) {
  paste0("projects/", gee_project(call = call), "/assets")
}

#' Is an asset name a root folder (`projects/p/assets`, `users/me`)?
#' @keywords internal
#' @noRd
is_asset_root <- function(name) {
  grepl("^projects/[^/]+/assets/?$", name) ||
    grepl("^projects/earthengine-legacy/assets/users/[^/]+/?$", name)
}

#' Asset type as shown to users ("IMAGE_COLLECTION" -> "ImageCollection")
#' @keywords internal
#' @noRd
asset_type <- function(x) {
  x <- x %||% "TYPE_UNSPECIFIED"
  out <- .asset_types[x]
  unname(ifelse(is.na(out), x, out))
}

#' Validate `type`: accepts "Image", "image", "IMAGE_COLLECTION", ...
#' @keywords internal
#' @noRd
asset_type_arg <- function(type, call = rlang::caller_env()) {
  known <- unname(.asset_types)
  out <- vapply(type, function(t) {
    hit <- known[tolower(known) == tolower(gsub("_", "", t))]
    if (length(hit) == 0) hit <- asset_type(toupper(t))
    hit[[1]]
  }, character(1), USE.NAMES = FALSE)
  bad <- type[!out %in% known]
  if (length(bad) > 0) {
    cli::cli_abort(
      c("Unknown asset type{?s} {.val {bad}}.", "i" = "Use {.or {.val {known[-length(known)]}}}."),
      call = call
    )
  }
  out
}

#' GET an asset
#' @keywords internal
#' @noRd
get_asset <- function(name, call = rlang::caller_env()) {
  gee_request_resource(name, call = call) |>
    gee_perform_json()
}

#' All children of a folder or collection (follows page tokens)
#'
#' Root folders are listed with `projects/p:listAssets`, as the Python client
#' does.
#' @keywords internal
#' @noRd
list_children <- function(parent, filter = NULL, call = rlang::caller_env()) {
  resource <- if (grepl("^projects/[^/]+/assets/?$", parent)) {
    sub("/assets/?$", "", parent)
  } else {
    sub("/+$", "", parent)
  }
  out <- list()
  token <- NULL
  repeat {
    query <- list(pageSize = 1000)
    query$pageToken <- token
    query$filter <- filter
    page <- gee_request_resource(paste0(resource, ":listAssets"), query = query, call = call) |>
      gee_perform_json()
    out <- c(out, page$assets %||% list())
    token <- page$nextPageToken
    if (is.null(token) || !nzchar(token)) break
  }
  out
}

#' Assets (from listAssets) as a data frame
#' @keywords internal
#' @noRd
assets_data_frame <- function(assets) {
  chr <- function(field) vapply(assets, function(a) a[[field]] %||% NA_character_, character(1))
  time <- function(field) {
    x <- lapply(assets, function(a) parse_timestamp(a[[field]]))
    if (length(x) == 0) return(as.POSIXct(numeric(0), origin = "1970-01-01", tz = "UTC"))
    out <- do.call(c, x)
    attr(out, "tzone") <- "UTC"
    out
  }
  data.frame(
    id = chr("name"),
    type = asset_type(chr("type")),
    updated = time("updateTime"),
    start_time = time("startTime"),
    end_time = time("endTime"),
    size_bytes = vapply(assets, function(a) as.numeric(a$sizeBytes %||% NA), numeric(1)),
    stringsAsFactors = FALSE
  )
}

#' Sizes of assets, fetched in parallel
#' @keywords internal
#' @noRd
asset_sizes <- function(names) {
  reqs <- lapply(names, function(n) gee_request_resource(n))
  resps <- httr2::req_perform_parallel(reqs, on_error = "stop", progress = FALSE)
  vapply(resps, function(r) {
    as.numeric(httr2::resp_body_json(r)$sizeBytes %||% NA)
  }, numeric(1))
}

#' Create a folder or image collection (and its parents)
#' @keywords internal
#' @noRd
create_asset <- function(name, type, properties = NULL, parents = FALSE, call = rlang::caller_env()) {
  m <- regmatches(name, regexec("^(projects/[^/]+)/assets/(.+)$", name))[[1]]
  if (length(m) == 0 || !nzchar(sub("/+$", "", m[3]))) {
    cli::cli_abort("Cannot create an asset at {.val {name}}.", call = call)
  }
  parent <- m[2]
  asset_id <- sub("/+$", "", m[3])
  if (parents) {
    parts <- strsplit(asset_id, "/", fixed = TRUE)[[1]]
    if (length(parts) > 1) {
      for (i in seq_len(length(parts) - 1)) {
        folder <- paste0(parent, "/assets/", paste(parts[seq_len(i)], collapse = "/"))
        if (!gee_asset_exists(folder)) create_asset(folder, "FOLDER", call = call)
      }
    }
  }
  body <- list(type = type)
  if (length(properties) > 0) body$properties <- properties
  gee_request_resource(paste0(parent, "/assets"), body = body, query = list(assetId = asset_id), call = call) |>
    gee_perform_json()
  invisible(paste0(parent, "/assets/", asset_id))
}

#' Copy or move an asset, recursively for folders and collections
#' @keywords internal
#' @noRd
transfer_asset <- function(from, to, op, overwrite, recursive, quiet, call = rlang::caller_env()) {
  if (is_asset_root(from)) {
    cli::cli_abort("Cannot {op} the root folder {.val {from}}.", call = call)
  }
  type <- asset_type(get_asset(from, call = call)$type)
  if (!type %in% c("Folder", "ImageCollection")) {
    body <- list(destinationName = to)
    if (op == "copy") body$overwrite <- overwrite
    gee_request_resource(paste0(from, ":", op), body = body, call = call) |>
      gee_perform_json()
    if (!quiet) cli::cli_inform(c("v" = "{if (op == 'copy') 'Copied' else 'Moved'} {.val {from}} to {.val {to}}."))
    return(invisible(to))
  }
  children <- list_children(from, call = call)
  if (length(children) > 0 && !recursive) {
    cli::cli_abort(
      c(
        "{.val {from}} is a {type} with {length(children)} asset{?s}.",
        "i" = "Use {.code recursive = TRUE} to {op} it with its contents."
      ),
      call = call
    )
  }
  if (!gee_asset_exists(to)) {
    create_asset(to, if (type == "Folder") "FOLDER" else "IMAGE_COLLECTION", call = call)
  }
  for (child in children) {
    rel <- substring(child$name, nchar(from) + 2)
    transfer_asset(child$name, paste0(to, "/", rel), op, overwrite, recursive, quiet = TRUE, call = call)
  }
  if (op == "move") {
    gee_request_resource(from, method = "DELETE", call = call) |> httr2::req_perform()
  }
  if (!quiet) {
    cli::cli_inform(c("v" = "{if (op == 'copy') 'Copied' else 'Moved'} {.val {from}} ({length(children)} asset{?s}) to {.val {to}}."))
  }
  invisible(to)
}

#' @keywords internal
#' @noRd
get_iam_policy <- function(name, call = rlang::caller_env()) {
  gee_request_resource(paste0(name, ":getIamPolicy"), body = empty_object(), call = call) |>
    gee_perform_json()
}

#' IAM policy -> ACL (`convert_iam_policy_to_acl()` in the Python client)
#' @keywords internal
#' @noRd
policy_to_acl <- function(policy) {
  members <- function(role) {
    for (b in policy$bindings %||% list()) {
      if (identical(b$role, role)) return(as.character(unlist(b$members)))
    }
    character(0)
  }
  readers <- members("roles/viewer")
  list(
    owners = members("roles/owner"),
    writers = members("roles/editor"),
    readers = setdiff(readers, "allUsers"),
    all_users_can_read = "allUsers" %in% readers
  )
}

#' ACL -> IAM policy (`convert_acl_to_iam_policy()` in the Python client)
#' @keywords internal
#' @noRd
acl_to_policy <- function(acl) {
  readers <- c(acl$readers, if (isTRUE(acl$all_users_can_read)) "allUsers")
  bindings <- list()
  if (length(acl$owners) > 0) bindings <- c(bindings, list(list(role = "roles/owner", members = as.list(acl$owners))))
  if (length(readers) > 0) bindings <- c(bindings, list(list(role = "roles/viewer", members = as.list(readers))))
  if (length(acl$writers) > 0) bindings <- c(bindings, list(list(role = "roles/editor", members = as.list(acl$writers))))
  list(bindings = bindings)
}

#' Bare emails -> "user:email"
#' @keywords internal
#' @noRd
member_names <- function(x) {
  x <- as.character(x)
  bare <- !grepl(":", x, fixed = TRUE) & x != "allUsers"
  x[bare] <- paste0("user:", x[bare])
  unique(x)
}

#' Date, POSIXct or string -> RFC 3339 timestamp
#' @keywords internal
#' @noRd
rfc3339 <- function(x, arg, call = rlang::caller_env()) {
  if (is.character(x) && length(x) == 1) {
    parsed <- as.POSIXct(x, tz = "UTC", tryFormats = c("%Y-%m-%dT%H:%M:%OS", "%Y-%m-%d %H:%M:%OS", "%Y-%m-%d"), optional = TRUE)
    if (is.na(parsed)) {
      cli::cli_abort("{.arg {arg}} must be a date or time, e.g. {.val 2024-06-01}.", call = call)
    }
    x <- parsed
  }
  if (inherits(x, "Date")) x <- as.POSIXct(x, tz = "UTC")
  if (!inherits(x, "POSIXct") || length(x) != 1 || is.na(x)) {
    cli::cli_abort("{.arg {arg}} must be a single {.cls Date}, {.cls POSIXct} or date string.", call = call)
  }
  format(x, "%Y-%m-%dT%H:%M:%SZ", tz = "UTC")
}

#' @keywords internal
#' @noRd
assert_properties <- function(x, null_ok = FALSE, arg = rlang::caller_arg(x), call = rlang::caller_env()) {
  if (null_ok && is.null(x)) return(invisible(x))
  if (!is.list(x) || (length(x) > 0 && (is.null(names(x)) || any(!nzchar(names(x)))))) {
    cli::cli_abort("{.arg {arg}} must be a named list.", call = call)
  }
  invisible(x)
}
