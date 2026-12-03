completed_operation <- function(uri, description = "dem", created = "2026-12-03T10:00:00Z") {
  list(
    name = "projects/test-project/operations/ABC123",
    metadata = list(
      state = "SUCCEEDED", description = description, type = "EXPORT_IMAGE",
      createTime = created, destinationUris = list(uri)
    ),
    done = TRUE
  )
}

drive_file <- function(id, name, created = "2026-12-03T10:05:00Z") {
  list(id = id, name = name, size = "4", createdTime = created)
}

describe("task_destination()", {
  it("reads Drive and Cloud Storage destinations", {
    st <- new_gee_task(completed_operation("https://drive.google.com/#folders/FOLDER_1"))
    expect_equal(task_destination(st), list(type = "drive", folder_id = "FOLDER_1", prefix = NULL))
    expect_equal(task_destination(st, list(type = "drive", prefix = "p"))$prefix, "p")

    st <- new_gee_task(completed_operation("https://console.developers.google.com/storage/browser/my-bucket/exports/"))
    expect_equal(task_destination(st), list(type = "gcs", bucket = "my-bucket", prefix = NULL))
    d <- list(type = "gcs", bucket = "b", prefix = "x/y")
    expect_equal(task_destination(st, d), d)
  })

  it("rejects asset exports and unknown destinations", {
    st <- new_gee_task(completed_operation("https://code.earthengine.google.com/?asset=projects/p/assets/a"))
    expect_error(task_destination(st), "asset")
    expect_error(task_destination(st, list(type = "asset")), "asset")
    expect_error(task_destination(new_gee_task(completed_operation("https://example.com"))), "Cannot tell")
  })
})

describe("select_export_files()", {
  it("keeps the files of the export", {
    files <- files_data_frame(
      id = as.character(1:6),
      name = c("dem.tif", "dem-0000000000-0000000256.tif", "dem2.tif", "demx.tif", "old/dem.tif", "dem.tif"),
      size = rep(1, 6),
      created = c(rep("2026-12-03T10:05:00Z", 5), "2026-01-01T00:00:00Z")
    )
    created <- as.POSIXct("2026-12-03 10:00:00", tz = "UTC")
    expect_equal(select_export_files(files, "dem", created)$id, c("1", "2"))
    expect_equal(select_export_files(files, "dem", NA)$id, c("1", "2", "6"))
    expect_equal(select_export_files(files, "old/dem", created)$id, "5")
  })
})

describe("gee_task_download()", {
  it("downloads files from Google Drive", {
    local_gee_session()
    withr::local_options(gee4r.quiet = TRUE)
    seen <- character(0)
    httr2::local_mocked_responses(function(req) {
      seen <<- c(seen, req$url)
      if (grepl("earthengine.googleapis.com", req$url)) {
        return(httr2::response_json(body = completed_operation("https://drive.google.com/#folders/F1")))
      }
      expect_equal(req$headers$`x-goog-user-project`, "test-project")
      if (grepl("/drive/v3/files[?]", req$url)) {
        expect_match(utils::URLdecode(req$url), "'F1' in parents")
        if (!grepl("pageToken", req$url)) {
          return(httr2::response_json(body = list(
            files = list(drive_file("a", "dem-0000000000-0000000000.tif"), drive_file("x", "other.csv")),
            nextPageToken = "p2"
          )))
        }
        return(httr2::response_json(body = list(files = list(
          drive_file("b", "dem-0000000000-0000000256.tif"),
          drive_file("c", "dem.tif", created = "2025-01-01T00:00:00Z")
        ))))
      }
      if (grepl("/drive/v3/files/[ab][?]alt=media", req$url)) {
        return(httr2::response(200, body = charToRaw(sub("^.*/files/(.).*$", "\\1", req$url))))
      }
      stop("unexpected request ", req$url)
    })
    dir <- withr::local_tempdir()
    files <- gee_task_download("ABC123", path = dir)
    expect_equal(basename(files), c("dem-0000000000-0000000000.tif", "dem-0000000000-0000000256.tif"))
    expect_equal(readLines(files[1], warn = FALSE), "a")
    expect_equal(readLines(files[2], warn = FALSE), "b")
    expect_false(any(file.exists(paste0(files, ".part"))))
    expect_error(gee_task_download("ABC123", path = dir), "already exist")
    expect_length(gee_task_download("ABC123", path = dir, overwrite = TRUE), 2)
    expect_error(gee_task_download("ABC123", path = dir, prefix = "nothing"), "No files")
  })

  it("downloads files from Cloud Storage with the prefix of the export", {
    local_gee_session()
    withr::local_options(gee4r.quiet = TRUE)
    httr2::local_mocked_responses(function(req) {
      if (grepl("image:export$", req$url)) {
        return(httr2::response_json(body = list(name = "projects/test-project/operations/ABC123", metadata = list(description = "dem"))))
      }
      if (grepl("earthengine.googleapis.com", req$url)) {
        return(httr2::response_json(body = completed_operation("https://console.developers.google.com/storage/browser/my-bucket/")))
      }
      if (grepl("/storage/v1/b/my-bucket/o[?]", req$url)) {
        expect_match(req$url, "prefix=exports%2Fdem")
        return(httr2::response_json(body = list(items = list(
          list(name = "exports/dem.tif", size = "3", timeCreated = "2026-12-03T10:05:00.5Z")
        ))))
      }
      if (grepl("/storage/v1/b/my-bucket/o/exports%2Fdem.tif[?]alt=media", req$url)) {
        return(httr2::response(200, body = charToRaw("tif")))
      }
      stop("unexpected request ", req$url)
    })
    task <- gee_export_image_to_gcs(gee_image("X"), "my-bucket", "dem", prefix = "exports/dem")
    expect_equal(task$destination, list(type = "gcs", bucket = "my-bucket", prefix = "exports/dem"))
    files <- gee_task_download(task, path = withr::local_tempdir())
    expect_equal(basename(files), "dem.tif")
    expect_equal(readLines(files, warn = FALSE), "tif")
  })

  it("fails for tasks that have not completed", {
    local_gee_session()
    httr2::local_mocked_responses(function(req) {
      httr2::response_json(body = list(
        name = "projects/test-project/operations/ABC123",
        metadata = list(state = "RUNNING", description = "dem")
      ))
    })
    expect_error(gee_task_download("ABC123", wait = FALSE), "has not completed")
  })

  it("explains missing Drive scopes and disabled APIs", {
    local_gee_session()
    resp <- httr2::response_json(status_code = 403, body = list(error = list(
      code = 403, message = "Request had insufficient authentication scopes.",
      details = list(list(reason = "ACCESS_TOKEN_SCOPE_INSUFFICIENT"))
    )))
    expect_match(paste(google_error_body(resp, "Google Drive"), collapse = " "), "gee_scopes\\(drive = TRUE\\)")
    resp <- httr2::response_json(status_code = 403, body = list(error = list(
      code = 403, message = "Drive API has not been used",
      details = list(list(reason = "SERVICE_DISABLED"))
    )))
    expect_match(paste(google_error_body(resp, "Google Drive"), collapse = " "), "Enable the Google Drive API")
  })
})

describe("gee_scopes()", {
  it("adds the Drive scope on request", {
    expect_length(gee_scopes(), 2)
    expect_equal(gee_scopes(drive = TRUE)[3], "https://www.googleapis.com/auth/drive.readonly")
  })
})
