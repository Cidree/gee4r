# Live tests against the Earth Engine API. They only run when
# GEE4R_TEST_PROJECT is set to a project registered for Earth Engine and
# credentials are available (see ?gee_auth), and never on CRAN.

skip_if_no_gee <- function() {
  skip_on_cran()
  project <- Sys.getenv("GEE4R_TEST_PROJECT")
  skip_if(!nzchar(project), "GEE4R_TEST_PROJECT is not set")
  if (!gee_is_initialized() || !identical(.gee_env$project, project)) {
    ok <- tryCatch(gee_initialize(project = project, quiet = TRUE), error = function(e) FALSE)
    skip_if(!isTRUE(ok), "Could not connect to Earth Engine")
  }
}

describe("live: values", {
  it("computes numbers and metadata", {
    skip_if_no_gee()
    expect_equal(gee_get_info(gee_number(1)$add(2)), 3)
    expect_equal(gee_get_info(gee_image("USGS/SRTMGL1_003")$bandNames()), "elevation")
    info <- gee_get_info(gee_image("USGS/SRTMGL1_003"))
    expect_s3_class(info, "gee_info")
    expect_match(format(info)[1], "Image USGS/SRTMGL1_003", fixed = TRUE)
  })

  it("computes operators and math functions", {
    skip_if_no_gee()
    expect_equal(gee_get_info(sqrt(gee_number(2)^4) - 1), 3)
    value <- gee_image_reduce_region(
      (gee_image(1) + 2) * 3 > 8,
      reducer = gee$Reducer$first(),
      geometry = gee_geometry_point(c(-3.7, 40.4)),
      scale = 1000
    )
    expect_equal(unlist(gee_get_info(value)), c(constant = 1))
  })

  it("maps R functions over collections", {
    skip_if_no_gee()
    n <- gee_image_collection("COPERNICUS/S2_SR_HARMONIZED") |>
      gee_collection_filter_bounds(gee_geometry_point(c(-3.7, 40.4))) |>
      gee_collection_filter_date("2024-06-01", "2024-06-20") |>
      gee_collection_map(\(img) img$normalizedDifference(c("B8", "B4"))$rename("ndvi")) |>
      gee_collection_first() |>
      gee_image_band_names() |>
      gee_get_info()
    expect_equal(n, "ndvi")
  })
})

describe("live: rasters", {
  it("downloads a DEM crop", {
    skip_if_no_gee()
    skip_if_not_installed("terra")
    dem <- gee_image("USGS/SRTMGL1_003")
    r <- gee_as_terra(dem, region = c(-3.8, 40.4, -3.7, 40.5), scale = 90, quiet = TRUE)
    expect_s4_class(r, "SpatRaster")
    expect_equal(names(r), "elevation")
    expect_true(terra::same.crs(r, "EPSG:4326"))
    v <- terra::values(r)
    expect_true(all(v > 400 & v < 1200, na.rm = TRUE))
  })

  it("gives the same result in one or several chunks", {
    skip_if_no_gee()
    skip_if_not_installed("terra")
    dem <- gee_image("USGS/SRTMGL1_003")
    region <- c(-3.8, 40.4, -3.7, 40.5)
    one <- gee_as_terra(dem, region = region, scale = 90, quiet = TRUE)
    withr::local_options(gee4r.max_request_mb = 0.002)
    many <- gee_as_terra(dem, region = region, scale = 90, quiet = TRUE)
    expect_equal(terra::values(many), terra::values(one))
  })

  it("downloads in projected coordinates", {
    skip_if_no_gee()
    skip_if_not_installed("terra")
    r <- gee_as_terra(
      gee_image("USGS/SRTMGL1_003"),
      region = c(-3.8, 40.4, -3.7, 40.5), crs = "EPSG:25830", scale = 100, quiet = TRUE
    )
    expect_true(terra::same.crs(r, "EPSG:25830"))
    expect_equal(terra::res(r), c(100, 100))
  })
})

describe("live: image collections", {
  it("downloads one layer per image, equal to the single images", {
    skip_if_no_gee()
    skip_if_not_installed("terra")
    region <- c(-3.71, 40.40, -3.70, 40.41)
    ndvi <- gee_image_collection("COPERNICUS/S2_SR_HARMONIZED") |>
      gee_collection_filter_bounds(region) |>
      gee_collection_filter_date("2024-07-01", "2024-07-10") |>
      gee_collection_map(\(img) {
        img$normalizedDifference(c("B8", "B4"))$
          rename("ndvi")$
          copyProperties(img, list("system:time_start"))
      })
    r <- gee_as_terra(ndvi, region = region, scale = 50, na_value = -9999, quiet = TRUE)
    ids <- gee_get_info(gee_collection_aggregate_array(ndvi, "system:index"))
    expect_equal(names(r), paste0(ids, "_ndvi"))
    expect_equal(format(terra::time(r), "%Y%m%d"), substr(ids, 1, 8))
    last <- gee_image(paste0("COPERNICUS/S2_SR_HARMONIZED/", ids[length(ids)]))$
      normalizedDifference(c("B8", "B4")) |>
      gee_as_terra(region = region, scale = 50, na_value = -9999, quiet = TRUE)
    expect_equal(unname(terra::values(r[[length(ids)]])), unname(terra::values(last)))
  })
})

describe("live: vectors", {
  it("downloads features as sf and duckspatial", {
    skip_if_no_gee()
    skip_if_not_installed("sf")
    spain <- gee_feature_collection("USDOS/LSIB_SIMPLE/2017") |>
      gee_collection_filter(gee_filter_eq("country_na", "Spain"))
    s <- gee_as_sf(spain, quiet = TRUE)
    expect_equal(nrow(s), 1)
    expect_equal(s$country_na, "Spain")
    pts <- gee_feature_collection("WRI/GPPD/power_plants") |>
      gee_as_sf(max_features = 250, page_size = 100, quiet = TRUE)
    expect_equal(nrow(pts), 250)
    skip_if_not_installed("duckspatial")
    d <- gee_as_duckspatial(spain, quiet = TRUE)
    expect_s3_class(d, "duckspatial_df")
  })
})

describe("live: maps", {
  it("creates tile URLs that load without authentication", {
    skip_if_no_gee()
    url <- gee_image("USGS/SRTMGL1_003") |>
      gee_tile_url(vis = list(min = 0, max = 3000, palette = c("white", "brown")))
    expect_match(url, "/tiles/\\{z\\}/\\{x\\}/\\{y\\}$")
    tile <- sub("{z}/{x}/{y}", "6/31/24", url, fixed = TRUE)
    resp <- httr2::request(tile) |>
      httr2::req_error(is_error = function(resp) FALSE) |>
      httr2::req_perform()
    expect_equal(httr2::resp_status(resp), 200)
    expect_match(httr2::resp_content_type(resp), "^image/")
  })
})

describe("live: terrain", {
  it("encodes elevations that the browser can decode", {
    skip_if_no_gee()
    skip_if_not_installed("terra")
    # Picos de Europa: the highest peak is at 2650 m
    url <- create_tiles(encode_elevation(gee_image("USGS/SRTMGL1_003")), format = "PNG")
    resp <- httr2::request(sub("{z}/{x}/{y}", "12/1993/1503", url, fixed = TRUE)) |>
      httr2::req_perform()
    expect_equal(httr2::resp_content_type(resp), "image/png")
    f <- withr::local_tempfile(fileext = ".png")
    writeBin(httr2::resp_body_raw(resp), f)
    v <- terra::values(suppressWarnings(terra::rast(f)))
    elevation <- -10000 + (v[, 1] * 256^2 + v[, 2] * 256 + v[, 3]) * 0.1
    expect_true(all(elevation > 0 & elevation < 2700))
    expect_gt(max(elevation), 1500)
  })
})

describe("live: map styles", {
  it("computes the percentile stretch of one or several images", {
    skip_if_no_gee()
    dem <- gee_image("USGS/SRTMGL1_003")
    vis <- list(stretch = "percentile")
    region <- c(-4.5, 40, -3, 41)
    one <- stretch_vis(list(dem), vis, region)
    expect_gt(one$min, 300)
    expect_lt(one$max, 2430)
    expect_gt(one$max, one$min)
    two <- stretch_vis(list(dem, dem$multiply(2)), vis, region)
    expect_equal(two$min, one$min, tolerance = 0.01)
    expect_equal(two$max, 2 * one$max, tolerance = 0.01)
  })

  it("draws the classes of a dataset", {
    skip_if_no_gee()
    vis <- gee_dataset_vis("ESA/WorldCover/v200")
    expect_equal(nrow(vis$classes), 11)
    # The colors must be the ones that Earth Engine stores in the image.
    region <- c(-3.8, 40.4, -3.7, 40.5)
    img <- gee_image("ESA/WorldCover/v200/2021")
    pixels <- function(vis) {
      f <- gee_thumbnail(img, vis = vis, region = region, dimensions = 100, plot = FALSE)
      terra::values(suppressWarnings(terra::rast(f)))[, 1:3]
    }
    expect_equal(pixels(vis), pixels(list(bands = "Map")), ignore_attr = TRUE)
  })

  it("stretches thumbnails and animations", {
    skip_if_no_gee()
    vis <- list(stretch = "percentile", palette = c("white", "darkgreen"))
    region <- c(-4.5, 40, -3, 41)
    f <- gee_thumbnail(gee_image("USGS/SRTMGL1_003"), vis = vis, region = region, dimensions = 100, plot = FALSE)
    expect_gt(file.size(f), 1000)
    url <- gee_image_collection("MODIS/061/MOD13Q1") |>
      gee_collection_filter_date("2024-01-01", "2024-02-01") |>
      gee_image_collection_select("NDVI") |>
      gee_video_thumbnail_url(vis = vis, region = region, dimensions = 100)
    resp <- httr2::req_perform(httr2::request(url))
    expect_equal(httr2::resp_content_type(resp), "image/gif")
  })

  it("maps a collection with the recommended style", {
    skip_if_no_gee()
    skip_if_not_installed("mapgl", "0.5.2")
    m <- gee_image_collection("MODIS/061/MOD13Q1") |>
      gee_collection_filter_date("2024-01-01", "2024-02-01") |>
      gee_map_collection(vis = gee_dataset_vis("MODIS/061/MOD13Q1"), center = FALSE, legend = TRUE)
    expect_equal(vapply(m$x$layers, `[[`, "", "id"), c("2024-01-01", "2024-01-17"))
  })
})

describe("live: catalog", {
  it("finds datasets in the public catalog", {
    skip_on_cran()
    skip_if_offline("raw.githubusercontent.com")
    out <- gee_search_datasets("SRTMGL1")
    expect_true("USGS/SRTMGL1_003" %in% out$id)
  })
})

describe("live: client-side helpers", {
  it("evaluates expression(), sort() and FeatureCollection select()", {
    skip_if_no_gee()
    dem <- gee_image("USGS/SRTMGL1_003")
    pt <- gee_geometry_point(c(-3.7, 40.4))
    value <- function(img) {
      gee_get_info(img$reduceRegion(gee$Reducer$first(), pt, 30))[[1]]
    }
    expect_equal(
      value(dem$expression("b(0) * K", list(K = 2))),
      2 * value(dem)
    )

    fc <- gee_feature_collection("USDOS/LSIB_SIMPLE/2017") |>
      gee_collection_filter(gee_filter_in_list("country_na", c("Spain", "France", "Portugal")))
    sorted <- gee_get_info(fc$sort("country_na", FALSE)$aggregate_array("country_na"))
    expect_equal(unlist(sorted), c("Spain", "Portugal", "France"))

    selected <- gee_get_info(fc$select(list("country_na"), list("name"), retainGeometry = FALSE)$first())
    expect_equal(names(selected$properties), "name")
    expect_null(selected$geometry)
  })
})

describe("live: export tasks", {
  it("exports an image and a table to assets and follows the tasks", {
    skip_if_no_gee()
    withr::local_options(gee4r.quiet = TRUE)
    project <- gee_project()
    delete_asset <- function(id) {
      tryCatch(
        gee_request_resource(paste0("projects/", project, "/assets/", id)) |>
          httr2::req_method("DELETE") |>
          httr2::req_perform(),
        error = function(e) NULL
      )
    }
    withr::defer({
      delete_asset("gee4r_test_export_image")
      delete_asset("gee4r_test_export_table")
    })

    dem <- gee_image("USGS/SRTMGL1_003")
    task <- gee_export_image_to_asset(
      dem, "gee4r_test_export_image",
      description = "gee4r_test_export_image",
      region = c(-3.75, 40.4, -3.7, 40.45), scale = 90, overwrite = TRUE
    )
    expect_s3_class(task, "gee_task")
    expect_true(task$state %in% c("READY", "RUNNING"))
    expect_equal(gee_task_status(task$id)$description, "gee4r_test_export_image")
    expect_true(task$id %in% gee_task_list(n = 50)$id)
    done <- gee_task_wait(task, timeout = 600, interval = 5)
    expect_equal(done$state, "COMPLETED")
    info <- gee_get_info(gee_image(paste0("projects/", project, "/assets/gee4r_test_export_image")))
    expect_equal(info$bands[[1]]$id, "elevation")

    pts <- gee_feature_collection(list(
      gee_feature(gee_geometry_point(c(-3.7, 40.4)), list(name = "a")),
      gee_feature(gee_geometry_point(c(-3.6, 40.5)), list(name = "b"))
    ))
    task <- gee_export_table_to_asset(pts, "gee4r_test_export_table", overwrite = TRUE)
    done <- gee_task_wait(task, timeout = 600, interval = 5)
    expect_equal(done$state, "COMPLETED")
    out <- gee_as_sf(gee_feature_collection(paste0("projects/", project, "/assets/gee4r_test_export_table")))
    expect_equal(sort(out$name), c("a", "b"))

    # A task that fails: an invalid destination name.
    expect_error(
      gee_export_table_to_asset(pts, "projects/earthengine-public/assets/gee4r_no_permission"),
      "."
    )
  })
})

describe("live: downloading exports", {
  # Opt-in: Drive needs credentials with the Drive scope (GEE4R_TEST_DRIVE=true),
  # Cloud Storage a bucket you can write to (GEE4R_TEST_BUCKET=<bucket>).
  dem <- gee_image("USGS/SRTMGL1_003")
  region <- c(-3.75, 40.4, -3.7, 40.45)

  it("downloads an image and a table from Google Drive", {
    skip_if_no_gee()
    skip_if_not(identical(Sys.getenv("GEE4R_TEST_DRIVE"), "true"), "GEE4R_TEST_DRIVE is not true")
    withr::local_options(gee4r.quiet = TRUE)
    dir <- withr::local_tempdir()
    task <- gee_export_image_to_drive(dem, "gee4r_test_download", folder = "gee4r_tests", region = region, scale = 90)
    files <- gee_task_download(task, path = dir, wait = TRUE)
    expect_equal(basename(files), "gee4r_test_download.tif")
    r <- terra::rast(files)
    expect_gt(terra::global(r, "max", na.rm = TRUE)[[1]], 500)

    pts <- gee_feature_collection(list(gee_feature(gee_geometry_point(c(-3.7, 40.4)), list(name = "a"))))
    task <- gee_export_table_to_drive(pts, "gee4r_test_download_table", folder = "gee4r_tests", file_format = "GeoJSON")
    out <- sf::read_sf(gee_task_download(task, path = dir))
    expect_equal(out$name, "a")
  })

  it("downloads an image from Cloud Storage", {
    skip_if_no_gee()
    bucket <- Sys.getenv("GEE4R_TEST_BUCKET")
    skip_if(!nzchar(bucket), "GEE4R_TEST_BUCKET is not set")
    withr::local_options(gee4r.quiet = TRUE)
    task <- gee_export_image_to_gcs(dem, bucket, "gee4r_test_download", prefix = "gee4r_tests/dem", region = region, scale = 90)
    files <- gee_task_download(task, path = withr::local_tempdir())
    expect_equal(basename(files), "dem.tif")
    expect_s4_class(terra::rast(files), "SpatRaster")
  })
})

describe("live: thumbnails and download URLs", {
  fetch <- function(url) {
    # The URLs work without credentials.
    httr2::request(url) |> httr2::req_perform() |> httr2::resp_body_raw()
  }
  region <- c(-3.75, 40.4, -3.7, 40.45)

  it("renders PNG thumbnails and GIF animations", {
    skip_if_no_gee()
    dem <- gee_image("USGS/SRTMGL1_003")
    png <- fetch(gee_thumbnail_url(dem, list(min = 500, max = 800, palette = c("black", "white")),
      region = region, dimensions = 64, format = "png"
    ))
    expect_equal(png[2:4], charToRaw("PNG"))
    s2 <- gee_image_collection("COPERNICUS/S2_SR_HARMONIZED") |>
      gee_collection_filter_bounds(region) |>
      gee_collection_filter_date("2024-06-01", "2024-07-01") |>
      gee_collection_limit(3)
    gif <- fetch(gee_video_thumbnail_url(s2, list(bands = c("B4", "B3", "B2"), min = 0, max = 3000),
      region = region, dimensions = 64, frames_per_second = 2
    ))
    expect_equal(gif[1:3], charToRaw("GIF"))
  })

  it("downloads GeoTIFFs and tables", {
    skip_if_no_gee()
    f <- withr::local_tempfile(fileext = ".tif")
    writeBin(fetch(gee_download_url(gee_image("USGS/SRTMGL1_003"), region = region, scale = 90, format = "geotiff")), f)
    expect_gt(terra::global(terra::rast(f), "max", na.rm = TRUE)[[1]], 500)
    pts <- gee_feature_collection(list(gee_feature(gee_geometry_point(c(-3.7, 40.4)), list(name = "a"))))
    csv <- rawToChar(fetch(gee_download_url(pts, selectors = "name")))
    expect_match(csv, "name")
  })
})

describe("live: assets", {
  it("creates, lists, updates, copies, moves and deletes assets", {
    skip_if_no_gee()
    withr::local_options(gee4r.quiet = TRUE)
    root <- paste0("gee4r_test_", paste(sample(letters, 8), collapse = ""))
    withr::defer(if (gee_asset_exists(root)) gee_asset_delete(root, recursive = TRUE))
    dem <- gee_image("USGS/SRTMGL1_003")

    gee_asset_create_collection(paste0(root, "/sub/coll"), parents = TRUE)
    task <- gee_export_image_to_asset(dem, paste0(root, "/dem"), region = c(-3.75, 40.4, -3.7, 40.45), scale = 90)
    gee_task_wait(task)

    out <- gee_asset_list(root, recursive = TRUE, size = TRUE)
    expect_setequal(basename(out$id), c("sub", "coll", "dem"))
    expect_gt(out$size_bytes[basename(out$id) == "dem"], 0)
    expect_equal(gee_asset_info(paste0(root, "/dem"))$type, "Image")

    gee_asset_set_properties(paste0(root, "/dem"), list(sensor = "SRTM", tmp = 1), start_time = "2000-02-11")
    gee_asset_set_properties(paste0(root, "/dem"), list(tmp = NULL))
    props <- gee_asset_info(paste0(root, "/dem"))$properties
    expect_equal(props$sensor, "SRTM")
    expect_null(props$tmp)

    gee_asset_copy(paste0(root, "/dem"), paste0(root, "/sub/coll/dem"))
    gee_asset_move(paste0(root, "/sub"), paste0(root, "/moved"), recursive = TRUE)
    expect_false(gee_asset_exists(paste0(root, "/sub")))
    expect_true(gee_asset_exists(paste0(root, "/moved/coll/dem")))

    expect_named(gee_asset_acl(paste0(root, "/dem")), c("owners", "writers", "readers", "all_users_can_read"))
    expect_gt(gee_asset_quota()$limit[1], 0)

    expect_error(gee_asset_delete(root), "not empty")
    gee_asset_delete(root, recursive = TRUE)
    expect_false(gee_asset_exists(root))
  })
})

describe("live: extraction", {
  it("extracts image values and time series for local features", {
    skip_if_no_gee()
    skip_if_not_installed("sf")
    pts <- sf::st_as_sf(
      data.frame(site = c("a", "b"), lon = c(-3.70, -4.12), lat = c(40.42, 40.95)),
      coords = c("lon", "lat"), crs = 4326
    )
    polys <- sf::st_buffer(sf::st_transform(pts, 25830), 2000)
    dem <- gee_image("USGS/SRTMGL1_003")

    out <- gee_extract(dem, polys, scale = 30, quiet = TRUE)
    expect_equal(out$site, c("a", "b"))
    expect_equal(sf::st_crs(out), sf::st_crs(25830))
    check <- gee_get_info(gee_image_reduce_region(dem, gee_reducer_mean(), gee_geometry(polys[1, ]), scale = 30))
    expect_equal(out$mean[1], check$elevation, tolerance = 1e-6)

    stats <- gee_extract(dem, polys, fun = c("min", "mean", "max"), scale = 30,
                         geometry = FALSE, quiet = TRUE)
    expect_setequal(names(stats), c("site", "min", "mean", "max"))
    expect_true(all(stats$min <= stats$mean & stats$mean <= stats$max))
    expect_equal(stats$mean, out$mean, tolerance = 1e-6)

    series <- gee_image_collection("MODIS/061/MOD13Q1") |>
      gee_collection_filter_date("2024-01-01", "2024-03-01") |>
      gee_image_collection_select("NDVI") |>
      gee_extract(pts, fun = "first", scale = 250, geometry = FALSE, quiet = TRUE)
    expect_equal(names(series), c("site", "image_id", "date", "first"))
    expect_equal(nrow(series), 2 * 4)
    expect_s3_class(series$date, "POSIXct")
    expect_false(anyNA(series$first))
  })
})
