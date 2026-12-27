# Thumbnail and download requests must match the Python client
# (`getThumbURL()`, ...): the reference bodies come from
# data-raw/python_golden.py ("thumb_*" cases).

golden <- jsonlite::read_json(test_path("fixtures", "golden.json"), simplifyVector = FALSE)

# Records the requests and answers with a resource name.
local_thumb_mock <- function(env = parent.frame()) {
  calls <- new.env()
  calls$requests <- list()
  httr2::local_mocked_responses(function(req) {
    calls$requests <- c(calls$requests, list(req))
    kind <- endpoint_of(req)
    httr2::response_json(body = list(name = paste0("projects/my-project/", kind, "/abc")))
  }, env = env)
  calls
}

last_request <- function(calls) calls$requests[[length(calls$requests)]]

# Checks the endpoint, the body and the URL of the last request.
expect_thumb_golden <- function(url, calls, case) {
  force(url)
  g <- golden[[paste0("thumb_", case)]]
  req <- last_request(calls)
  expect_equal(endpoint_of(req), g$endpoint, info = case)
  expect_match(req$url, "fields=name", fixed = TRUE)
  expect_equal(request_json(req), g$body, info = case)
  expect_equal(url, paste0("https://earthengine.googleapis.com", g$url), info = case)
}

dem <- gee_image("USGS/SRTMGL1_003")
lsib <- gee_feature_collection("USDOS/LSIB_SIMPLE/2017")
bbox <- c(-4, 40, -3.5, 40.5)
s2_ic <- gee_image_collection("COPERNICUS/S2_SR_HARMONIZED") |> gee_collection_limit(5)
dem_vis <- list(min = 0, max = 3000, palette = c("000000", "ffffff"))

describe("gee_thumbnail_url()", {
  it("matches the Python client", {
    local_gee_session()
    calls <- local_thumb_mock()
    url <- gee_thumbnail_url(dem, dem_vis, region = bbox, dimensions = 256, format = "png")
    expect_thumb_golden(url, calls, "image")
    expect_thumb_golden(gee_thumbnail_url(dem), calls, "image_defaults")
    url <- gee_thumbnail_url(
      dem,
      vis = list(bands = "elevation", min = 0, max = 2000),
      crs = "EPSG:32630", crs_transform = c(30, 0, 400000, 0, -30, 4500000),
      dimensions = "100x50", format = "jpg"
    )
    expect_thumb_golden(url, calls, "image_crs_transform")
    region <- gee_invoke("GeometryConstructors.Rectangle", coordinates = bbox, geodesic = FALSE)
    url <- gee_thumbnail_url(dem, region = region, scale = 500, crs = "EPSG:3857")
    expect_thumb_golden(url, calls, "image_scale_geometry")
  })

  it("accepts JavaScript-style parameters with $getThumbURL()", {
    local_gee_session()
    calls <- local_thumb_mock()
    url <- dem$getThumbURL(c(dem_vis, list(region = bbox, dimensions = 256, format = "png")))
    expect_thumb_golden(url, calls, "image")
    url <- dem$getThumbURL(
      bands = "elevation", min = 0, max = 2000, crs = "EPSG:32630",
      crsTransform = c(30, 0, 400000, 0, -30, 4500000), dimensions = "100x50", format = "jpg"
    )
    expect_thumb_golden(url, calls, "image_crs_transform")
    expect_error(dem$getThumbURL(list(foo = 1)), "Unknown parameter")
  })

  it("draws features and mosaics collections", {
    local_gee_session()
    calls <- local_thumb_mock()
    gee_thumbnail_url(lsib, list(color = "red"), region = bbox)
    body <- as.character(jsonlite::toJSON(request_json(last_request(calls)), auto_unbox = TRUE))
    expect_match(body, '"functionName":"Image.clip"[^$]*"functionName":"Collection.draw"')
    gee_thumbnail_url(s2_ic)
    body <- as.character(jsonlite::toJSON(request_json(last_request(calls)), auto_unbox = TRUE))
    expect_match(body, '"functionName":"ImageCollection.mosaic"', fixed = TRUE)
  })

  it("validates its arguments", {
    local_gee_session()
    expect_error(gee_thumbnail_url(1), "Earth Engine object")
    expect_error(gee_thumbnail_url(dem, list(1)), "named list")
    expect_error(gee_thumbnail_url(dem, format = "gif"), "format")
    expect_error(gee_thumbnail_url(dem, crs_transform = 1:6), "crs")
    expect_error(gee_thumbnail_url(gee_number(1)), "Number")
    expect_error(gee_thumbnail_url(dem, dimensions = "big"), "dimensions")
  })
})

describe("gee_video_thumbnail_url() and gee_filmstrip_thumbnail_url()", {
  it("match the Python client", {
    local_gee_session()
    calls <- local_thumb_mock()
    url <- gee_video_thumbnail_url(
      s2_ic,
      vis = list(bands = c("B4", "B3", "B2"), min = 0, max = 3000),
      region = bbox, dimensions = 300, crs = "EPSG:3857", frames_per_second = 2
    )
    expect_thumb_golden(url, calls, "video")
    expect_thumb_golden(gee_video_thumbnail_url(s2_ic), calls, "video_defaults")
    url <- gee_filmstrip_thumbnail_url(
      s2_ic,
      vis = list(bands = c("B4", "B3", "B2"), min = 0, max = 3000),
      region = bbox, dimensions = 128, format = "jpg"
    )
    expect_thumb_golden(url, calls, "filmstrip")
  })

  it("work as $ methods", {
    local_gee_session()
    calls <- local_thumb_mock()
    url <- s2_ic$getVideoThumbURL(list(
      bands = c("B4", "B3", "B2"), min = 0, max = 3000, region = bbox,
      dimensions = 300, crs = "EPSG:3857", framesPerSecond = 2
    ))
    expect_thumb_golden(url, calls, "video")
    url <- s2_ic$getFilmstripThumbURL(list(
      bands = c("B4", "B3", "B2"), min = 0, max = 3000, region = bbox,
      dimensions = 128, format = "jpg"
    ))
    expect_thumb_golden(url, calls, "filmstrip")
  })

  it("validate their arguments", {
    local_gee_session()
    expect_error(gee_video_thumbnail_url(dem), "ImageCollection")
    expect_error(gee_video_thumbnail_url(s2_ic, frames_per_second = -1), "frames_per_second")
    expect_error(gee_filmstrip_thumbnail_url(s2_ic, format = "gif"), "format")
  })
})

describe("stretch in thumbnails", {
  # Answers percentiles, bounds and image listings; keeps the other requests.
  local_stretch_mock <- function(stats, env = parent.frame()) {
    calls <- new.env()
    calls$text <- character()
    httr2::local_mocked_responses(function(req) {
      text <- as.character(jsonlite::toJSON(request_json(req), auto_unbox = TRUE))
      calls$text <- c(calls$text, text)
      result <- if (endpoint_of(req) != "value:compute") {
        return(httr2::response_json(body = list(name = "projects/my-project/x/abc")))
      } else if (grepl("Reducer.percentile", text, fixed = TRUE)) {
        stats
      } else if (grepl("Collection.toList", text, fixed = TRUE)) {
        lapply(c("i1", "i2"), function(id) list(id = id, names = list("b"), types = list(b = list())))
      } else {
        list(type = "Polygon", coordinates = list(list(
          list(-4, 40), list(-3.5, 40), list(-3.5, 40.5), list(-4, 40.5), list(-4, 40)
        )))
      }
      httr2::response_json(body = list(result = result))
    }, env = env)
    calls
  }
  vis <- list(palette = c("black", "white"), stretch = "percentile")

  it("sets the range of an image", {
    local_gee_session()
    calls <- local_stretch_mock(list(list(b_p2 = 11, b_p98 = 222)))
    gee_thumbnail_url(dem, vis, region = bbox)
    last <- calls$text[length(calls$text)]
    expect_match(last, '"min":\\{"constantValue":11\\}')
    expect_match(last, '"max":\\{"constantValue":222\\}')
    dem$getThumbURL(c(vis, list(region = bbox)))
    expect_equal(calls$text[length(calls$text)], last)
  })

  it("uses one range for all the frames", {
    local_gee_session()
    calls <- local_stretch_mock(list(list(b_p2 = 11, b_p98 = 200), list(b_p2 = 5, b_p98 = 222)))
    gee_video_thumbnail_url(s2_ic, vis, region = bbox)
    last <- calls$text[length(calls$text)]
    expect_match(last, '"min":\\{"constantValue":5\\}')
    expect_match(last, '"max":\\{"constantValue":222\\}')
    expect_no_error(gee_filmstrip_thumbnail_url(s2_ic, vis))
  })
})

describe("gee_download_url()", {
  it("matches the Python client for images", {
    local_gee_session()
    calls <- local_thumb_mock()
    expect_thumb_golden(gee_download_url(dem), calls, "download_defaults")
    url <- gee_download_url(dem, name = "dem", region = bbox, scale = 90, file_per_band = FALSE)
    expect_thumb_golden(url, calls, "download_zip")
    s2 <- gee_image("COPERNICUS/S2_SR_HARMONIZED/20230101T000000_20230101T000000_T30TVK")
    url <- gee_download_url(s2, bands = c("B4", "B8"), region = bbox, scale = 20, crs = "EPSG:32630")
    expect_thumb_golden(url, calls, "download_per_band")
    url <- gee_download_url(dem, bands = "elevation", dimensions = c(100, 100), scale = 30, format = "geotiff")
    expect_thumb_golden(url, calls, "download_geotiff")
    url <- gee_download_url(dem, region = bbox, dimensions = 64, format = "npy")
    expect_thumb_golden(url, calls, "download_npy")
  })

  it("matches the Python client for feature collections", {
    local_gee_session()
    calls <- local_thumb_mock()
    url <- gee_download_url(lsib, format = "geojson", selectors = c("country_na", "wld_rgn"), name = "countries")
    expect_thumb_golden(url, calls, "table")
    expect_thumb_golden(gee_download_url(lsib), calls, "table_defaults")
  })

  it("works as $getDownloadURL()", {
    local_gee_session()
    calls <- local_thumb_mock()
    s2 <- gee_image("COPERNICUS/S2_SR_HARMONIZED/20230101T000000_20230101T000000_T30TVK")
    url <- s2$getDownloadURL(list(
      bands = c("B4", "B8"), region = bbox, scale = 20, crs = "EPSG:32630",
      format = "ZIPPED_GEO_TIFF_PER_BAND"
    ))
    expect_thumb_golden(url, calls, "download_per_band")
    url <- dem$getDownloadURL(list(name = "dem", region = bbox, scale = 90, filePerBand = FALSE))
    expect_thumb_golden(url, calls, "download_zip")
    url <- dem$getDownloadURL(list(bands = "elevation", dimensions = c(100, 100), scale = 30, format = "GEO_TIFF"))
    expect_thumb_golden(url, calls, "download_geotiff")
    expect_thumb_golden(lsib$getDownloadURL("geojson", "country_na,wld_rgn", "countries"), calls, "table")
    expect_thumb_golden(lsib$getDownloadURL(), calls, "table_defaults")
  })

  it("validates its arguments", {
    local_gee_session()
    expect_error(gee_download_url(lsib, scale = 30), "only be used with images")
    expect_error(gee_download_url(dem, selectors = "a"), "feature collections")
    expect_error(gee_download_url(dem, format = "csv"), "format")
    expect_error(gee_download_url(lsib, format = "zip"), "format")
    expect_error(gee_download_url(s2_ic), "FeatureCollection")
    expect_error(
      gee_download_url(dem, region = bbox, scale = 30, dimensions = 100),
      "together"
    )
  })
})

describe("gee_thumbnail()", {
  skip_if_not_installed("terra")

  it("downloads and plots the thumbnail", {
    local_gee_session()
    png_file <- tempfile(fileext = ".png")
    grDevices::png(png_file, width = 10, height = 8)
    graphics::par(mar = c(0, 0, 0, 0))
    graphics::plot.new()
    graphics::rect(0, 0, 1, 1, col = "red")
    grDevices::dev.off()
    png_bytes <- readBin(png_file, "raw", file.size(png_file))
    httr2::local_mocked_responses(function(req) {
      if (grepl(":getPixels$", req$url)) {
        expect_null(req$headers$Authorization)
        return(httr2::response(status_code = 200, headers = list(`Content-Type` = "image/png"), body = png_bytes))
      }
      httr2::response_json(body = list(name = "projects/my-project/thumbnails/abc"))
    })
    out <- tempfile(fileext = ".png")
    pdf_file <- tempfile(fileext = ".pdf")
    grDevices::pdf(pdf_file)
    withr::defer(grDevices::dev.off())
    res <- gee_thumbnail(dem, vis = dem_vis, file = out)
    expect_equal(res, out)
    expect_equal(readBin(out, "raw", file.size(out)), png_bytes)
    expect_invisible(gee_thumbnail(dem, plot = FALSE))
  })
})
