# Export requests must match the Python client (`ee.batch.Export.*`): the
# reference bodies come from data-raw/python_golden.py ("export_*" cases).

golden <- jsonlite::read_json(test_path("fixtures", "golden.json"), simplifyVector = FALSE)

# Request body as JSON, the way it is sent (without the random requestId).
request_body <- function(request) {
  request$expression <- gee_encode(request$expression)
  jsonlite::parse_json(to_json(request), simplifyVector = FALSE)
}

expect_export_golden <- function(request, case) {
  expect_equal(request_body(request), golden[[paste0("export_", case)]], info = case)
}

dem <- gee_image("USGS/SRTMGL1_003")
lsib <- gee_feature_collection("USDOS/LSIB_SIMPLE/2017")
region <- gee_invoke("GeometryConstructors.Rectangle", coordinates = c(-4, 40, -3.5, 40.5), geodesic = FALSE)

operation <- function(state = "PENDING", done = FALSE, ...) {
  list(
    name = "projects/test-project/operations/ABC123",
    metadata = list(
      `@type` = "type.googleapis.com/google.earthengine.v1.OperationMetadata",
      state = state,
      description = "dem",
      type = "EXPORT_IMAGE",
      createTime = "2026-12-03T10:00:00.123Z",
      updateTime = "2026-12-03T10:01:00Z",
      ...
    ),
    done = done
  )
}

describe("image export requests match the Python client", {
  it("exports to Drive", {
    expect_export_golden(
      export_image_request(dem, "dem", "drive", list(folder = "gee4r"), region = region, scale = 90),
      "image_drive"
    )
    expect_export_golden(
      export_image_request(dem, "myExportImageTask", "drive", list()),
      "image_drive_defaults"
    )
    expect_export_golden(
      export_image_request(dem, "myExportImageTask", "drive", list(prefix = "out"), region = region),
      "image_drive_region_only"
    )
    expect_export_golden(
      export_image_request(
        dem, "d", "drive", list(),
        dimensions = "100x200", max_pixels = 1e13, cloud_optimized = TRUE, no_data = -9999,
        file_dimensions = 1024, skip_empty_tiles = TRUE, shard_size = 256, priority = 200
      ),
      "image_drive_tiff_options"
    )
  })

  it("exports to Cloud Storage", {
    expect_export_golden(
      export_image_request(
        dem, "dem", "gcs", list(bucket = "my-bucket", prefix = "exports/dem"),
        region = region, scale = 30, crs = "EPSG:32630", dimensions = 512
      ),
      "image_gcs"
    )
    expect_export_golden(
      export_image_request(
        dem, "myExportImageTask", "gcs", list(bucket = "b"),
        crs = "EPSG:32630", crs_transform = c(30, 0, 400000, 0, -30, 4500000), dimensions = c(100, 50)
      ),
      "image_gcs_crs_transform"
    )
    expect_export_golden(
      export_image_request(
        dem, "myExportImageTask", "gcs", list(bucket = "b"),
        file_format = "TFRecord", region = region, scale = 30
      ),
      "image_gcs_tfrecord"
    )
  })

  it("exports to assets", {
    expect_export_golden(
      export_image_request(
        dem, "dem", "asset",
        list(
          asset_id = "projects/my-project/assets/dem", overwrite = TRUE,
          pyramiding_policy = c(.default = "mean", elevation = "max")
        ),
        region = region, scale = 90, max_pixels = 1e9
      ),
      "image_asset"
    )
    expect_export_golden(
      export_image_request(
        dem, "myExportImageTask", "asset",
        list(asset_id = "users/me/dem", overwrite = FALSE),
        shard_size = 512
      ),
      "image_asset_legacy"
    )
  })
})

describe("table export requests match the Python client", {
  it("exports to Drive, Cloud Storage and assets", {
    expect_export_golden(
      export_table_request(
        lsib, "countries", "drive", list(folder = "gee4r"),
        file_format = "GeoJSON", selectors = c("country_na", "wld_rgn"), max_vertices = 1000
      ),
      "table_drive"
    )
    expect_export_golden(
      export_table_request(lsib, "myExportTableTask", "drive", list()),
      "table_drive_defaults"
    )
    expect_export_golden(
      export_table_request(
        lsib, "countries", "gcs", list(bucket = "my-bucket"),
        file_format = "SHP", selectors = "country_na,wld_rgn", priority = 10
      ),
      "table_gcs"
    )
    expect_export_golden(
      export_table_request(
        lsib, "countries", "asset",
        list(asset_id = "projects/my-project/assets/countries", overwrite = FALSE),
        max_vertices = 500
      ),
      "table_asset"
    )
  })
})

describe("export arguments", {
  it("validates inputs", {
    expect_error(export_image_request(lsib, "d", "drive", list()), "Image")
    expect_error(export_image_request(dem, "d", "drive", list(), crs_transform = c(1, 0, 0, 0, 1, 0)), "crs")
    expect_error(export_image_request(dem, "d", "drive", list(), crs = "EPSG:4326", crs_transform = 1:3), "6 numbers")
    expect_error(export_image_request(dem, "d", "drive", list(), dimensions = "axb"), "dimensions")
    expect_error(export_image_request(dem, "d", "drive", list(), priority = 10000), "between 0 and 9999")
    expect_error(export_image_request(dem, "d", "gcs", list(bucket = "b"), file_format = "TFRecord", cloud_optimized = TRUE), "GeoTIFF")
    expect_error(
      export_image_request(dem, "d", "asset", list(asset_id = "a", overwrite = FALSE, pyramiding_policy = "average")),
      "pyramiding_policy"
    )
    expect_error(export_table_request(dem, "d", "drive", list()), "FeatureCollection")
  })

  it("promotes features and geometries to collections", {
    r <- export_table_request(gee_geometry_point(c(1, 2)), "d", "drive", list())
    expect_true(gee_is(r$expression, "FeatureCollection"))
  })

  it("accepts sf objects and bounding boxes as region", {
    r <- export_image_request(dem, "d", "drive", list(), region = c(-4, 40, -3.5, 40.5))
    expect_equal(r$expression@node$fn, "Image.clip")
  })

  it("converts asset ids to asset names", {
    local_gee_session()
    expect_equal(asset_name("projects/my-project/assets/a/b"), "projects/my-project/assets/a/b")
    expect_equal(asset_name("users/me/a"), "projects/earthengine-legacy/assets/users/me/a")
    expect_equal(asset_name("exports/dem"), "projects/test-project/assets/exports/dem")
  })

  it("parses dimensions and formats", {
    expect_equal(parse_dimensions("100x200"), list(100L, 200L))
    expect_equal(parse_dimensions(512), list(512L))
    expect_equal(image_file_format("geotiff"), "GEO_TIFF")
    expect_equal(image_file_format("GEO_TIFF"), "GEO_TIFF")
    expect_equal(table_file_format("GeoJSON"), "GEO_JSON")
    expect_equal(int64_string(1e13), "10000000000000")
    expect_match(uuid4(), "^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$")
  })
})

describe("starting exports", {
  it("posts the request with a request id and returns a task", {
    local_gee_session()
    seen <- NULL
    httr2::local_mocked_responses(function(req) {
      seen <<- list(endpoint = endpoint_of(req), body = request_json(req))
      httr2::response_json(body = operation())
    })
    expect_message(
      task <- gee_export_image_to_drive(dem, "dem", folder = "gee4r", region = region, scale = 90),
      "Started task"
    )
    expect_equal(seen$endpoint, "image:export")
    expect_match(seen$body$requestId, "^[0-9a-f-]{36}$")
    seen$body$requestId <- NULL
    expect_equal(seen$body, golden$export_image_drive)
    expect_s3_class(task, "gee_task")
    expect_equal(task$id, "ABC123")
    expect_equal(task$state, "READY")
    expect_equal(task$description, "dem")

    gee_export_table_to_gcs(lsib, "my-bucket", "countries", file_format = "SHP", selectors = "country_na,wld_rgn", priority = 10) |>
      expect_message("Started task")
    expect_equal(seen$endpoint, "table:export")
    seen$body$requestId <- NULL
    expect_equal(seen$body, golden$export_table_gcs)
  })

  it("uses the current project for bare asset ids", {
    local_gee_session()
    seen <- NULL
    httr2::local_mocked_responses(function(req) {
      seen <<- request_json(req)
      httr2::response_json(body = operation())
    })
    withr::local_options(gee4r.quiet = TRUE)
    gee_export_image_to_asset(dem, "exports/dem", pyramiding_policy = "mode")
    expect_equal(seen$assetExportOptions$earthEngineDestination$name, "projects/test-project/assets/exports/dem")
    expect_equal(seen$assetExportOptions$pyramidingPolicy, "MODE")
    gee_export_table_to_asset(lsib, "exports/countries", overwrite = TRUE)
    expect_true(seen$assetExportOptions$earthEngineDestination$overwrite)
    gee_export_image_to_gcs(dem, "b", cloud_optimized = TRUE)
    expect_true(seen$fileExportOptions$geoTiffOptions$cloudOptimized)
    gee_export_table_to_drive(lsib, prefix = "x")
    expect_equal(seen$fileExportOptions$driveDestination$filenamePrefix, "x")
  })
})

describe("exporting image collections", {
  s2 <- gee_image_collection("COPERNICUS/S2_SR_HARMONIZED")
  mock_exports <- function(ids, env = parent.frame()) {
    seen <- new.env()
    seen$bodies <- list()
    httr2::local_mocked_responses(function(req) {
      body <- request_json(req)
      if (endpoint_of(req) == "value:compute") {
        return(httr2::response_json(body = list(result = as.list(ids))))
      }
      seen$bodies[[length(seen$bodies) + 1]] <- body
      op <- operation()
      op$metadata$description <- body$description
      httr2::response_json(body = op)
    }, env = env)
    seen
  }

  it("starts one task per image, named by image id", {
    local_gee_session()
    withr::local_options(gee4r.quiet = TRUE)
    seen <- mock_exports(c("a", "b"))
    tasks <- gee_export_image_to_drive(s2, "s2", folder = "gee4r", region = region, scale = 10)
    expect_named(tasks, c("a", "b"))
    expect_s3_class(tasks$b, "gee_task")
    expect_equal(tasks$b$description, "s2_b")
    expect_equal(tasks$b$destination, list(type = "drive", prefix = "s2_b"))
    drive <- lapply(seen$bodies, function(b) b$fileExportOptions$driveDestination)
    expect_equal(drive, list(
      list(folder = "gee4r", filenamePrefix = "s2_a"),
      list(folder = "gee4r", filenamePrefix = "s2_b")
    ))
    # Each task exports its own image.
    seen$bodies[[2]]$requestId <- NULL
    image_b <- gee_collection_first(gee_collection_filter(s2, gee_filter_eq("system:index", "b")))
    expect_equal(
      seen$bodies[[2]],
      request_body(export_image_request(
        image_b, "s2_b", "drive", list(folder = "gee4r", prefix = "s2_b"),
        region = region, scale = 10
      ))
    )
  })

  it("uses the prefix, bucket and asset collection", {
    local_gee_session()
    withr::local_options(gee4r.quiet = TRUE)
    seen <- mock_exports("a")
    task <- gee_export_image_to_gcs(s2, "my-bucket", "s2", prefix = "dir/img")[[1]]
    expect_equal(task$destination, list(type = "gcs", bucket = "my-bucket", prefix = "dir/img_a"))
    expect_equal(
      seen$bodies[[1]]$fileExportOptions$cloudStorageDestination,
      list(bucket = "my-bucket", filenamePrefix = "dir/img_a")
    )
    gee_export_image_to_asset(s2, "exports/s2/")
    expect_equal(
      seen$bodies[[2]]$assetExportOptions$earthEngineDestination$name,
      "projects/test-project/assets/exports/s2/a"
    )
  })

  it("starts no task when something is wrong", {
    local_gee_session()
    seen <- mock_exports(c("a", "b"))
    expect_error(gee_export_image_to_drive(s2, "s2", priority = 10000), "between 0 and 9999")
    expect_error(gee_export_image_to_drive(s2, 1), "description")
    expect_error(gee_export_image_to_asset(s2, 1), "asset_id")
    mock_exports(character(0))
    expect_error(gee_export_image_to_drive(s2, "s2"), "no images")
    mock_exports(c("a", "a"))
    expect_error(gee_export_image_to_drive(s2, "s2"), "same")
    expect_length(seen$bodies, 0)
  })
})

describe("tasks", {
  it("converts operations to tasks", {
    t <- new_gee_task(operation("SUCCEEDED", done = TRUE,
      destinationUris = list("https://drive.google.com/x"), batchEecuUsageSeconds = 1.5
    ))
    expect_equal(t$state, "COMPLETED")
    expect_equal(t$destination_uris, "https://drive.google.com/x")
    expect_equal(t$eecu_seconds, 1.5)
    expect_equal(format(t$created, "%Y-%m-%d %H:%M:%S"), "2026-12-03 10:00:00")
    f <- new_gee_task(c(operation("FAILED", done = TRUE), list(error = list(code = 3, message = "Too many pixels"))))
    expect_equal(f$error_message, "Too many pixels")
    expect_equal(new_gee_task(list(name = "projects/p/operations/X"))$state, "READY")
    expect_equal(new_gee_task(list(name = "projects/p/operations/X", done = TRUE))$state, "UNKNOWN")
    expect_true(is.na(new_gee_task(operation(startTime = "1970-01-01T00:00:00Z"))$started))
    expect_snapshot(print(t))
  })

  it("resolves task ids and operation names", {
    local_gee_session()
    expect_equal(operation_name("XYZ"), "projects/test-project/operations/XYZ")
    expect_equal(operation_name("projects/other/operations/XYZ"), "projects/other/operations/XYZ")
    expect_equal(operation_name(new_gee_task(operation())), "projects/test-project/operations/ABC123")
    expect_error(operation_name(1), "task id")
  })

  it("gets, cancels and lists tasks", {
    local_gee_session()
    withr::local_options(gee4r.quiet = TRUE)
    cancelled <- FALSE
    httr2::local_mocked_responses(function(req) {
      path <- sub("[?].*$", "", sub("^.*/v1/", "", req$url))
      if (grepl("^projects/[^/]+/operations/ABC123$", path)) {
        return(httr2::response_json(body = operation(if (cancelled) "CANCELLING" else "RUNNING", progress = 0.5)))
      }
      if (grepl("^projects/[^/]+/operations/ABC123:cancel$", path)) {
        expect_equal(request_json(req), setNames(list(), character(0)))
        cancelled <<- TRUE
        return(httr2::response_json(body = setNames(list(), character(0))))
      }
      if (path == "projects/test-project/operations") {
        expect_match(req$url, "pageSize=500")
        if (!grepl("pageToken", req$url)) {
          return(httr2::response_json(body = list(
            operations = list(operation("RUNNING"), operation("SUCCEEDED", done = TRUE)),
            nextPageToken = "p2"
          )))
        }
        return(httr2::response_json(body = list(operations = list(operation("FAILED", done = TRUE)))))
      }
      stop("unexpected request ", req$url)
    })
    s <- gee_task_status("projects/other/operations/ABC123")
    expect_equal(s$state, "RUNNING")
    expect_equal(s$progress, 0.5)
    expect_equal(gee_task_cancel(s)$state, "CANCEL_REQUESTED")
    expect_true(cancelled)

    all <- gee_task_list()
    expect_s3_class(all, "data.frame")
    expect_equal(all$state, c("RUNNING", "COMPLETED", "FAILED"))
    expect_equal(gee_task_list(state = "failed")$state, "FAILED")
    expect_equal(nrow(gee_task_list(n = 1)), 1)
    expect_error(gee_task_list(state = "DONE"), "Unknown task state")
  })

  it("waits for tasks", {
    local_gee_session()
    states <- c("PENDING", "RUNNING", "SUCCEEDED")
    i <- 0
    httr2::local_mocked_responses(function(req) {
      i <<- i + 1
      st <- states[min(i, length(states))]
      httr2::response_json(body = operation(st, done = st == "SUCCEEDED",
        destinationUris = if (st == "SUCCEEDED") list("https://drive.google.com/x")
      ))
    })
    expect_snapshot(t <- gee_task_wait("ABC123", interval = 0))
    expect_equal(t$state, "COMPLETED")

    states <- c("RUNNING", "FAILED")
    i <- 0
    expect_error(gee_task_wait("ABC123", interval = 0, quiet = TRUE), class = "gee4r_task_failed")
    states <- "CANCELLED"
    i <- 0
    expect_error(gee_task_wait("ABC123", interval = 0, quiet = TRUE), class = "gee4r_task_cancelled")
    states <- "RUNNING"
    i <- 0
    expect_error(gee_task_wait("ABC123", timeout = 0.5, interval = 1, quiet = TRUE), class = "gee4r_task_timeout")
  })
})
