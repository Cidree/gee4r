describe("chunk planning", {
  it("keeps small grids in one request", {
    ch <- plan_chunks(100, 50, bytes_per_pixel = 4, max_bytes = 1e6)
    expect_equal(nrow(ch), 1)
    expect_equal(ch$width, 100)
  })

  it("splits large grids within the limits", {
    ch <- plan_chunks(1000, 700, bytes_per_pixel = 8, max_bytes = 8 * 250^2)
    expect_true(all(ch$width * ch$height * 8 <= 8 * 250^2))
    expect_equal(sum(ch$width[ch$row == 0]), 1000)
    expect_equal(sum(ch$height[ch$col == 0]), 700)
    expect_equal(sum(ch$width * ch$height), 1000 * 700)
    side <- plan_chunks(40000, 10, bytes_per_pixel = 1, max_bytes = 1e9)
    expect_true(all(side$width <= .max_pixels_per_side))
    expect_error(plan_chunks(10, 10, bytes_per_pixel = 10, max_bytes = 5), "single pixel")
  })

  it("computes pixel sizes", {
    expect_equal(pixel_type_bytes(list(precision = "int", min = 0, max = 255)), 1)
    expect_equal(pixel_type_bytes(list(precision = "int", min = 0, max = 65535)), 2)
    expect_equal(pixel_type_bytes(list(precision = "int", min = -32768, max = 32767)), 2)
    expect_equal(pixel_type_bytes(list(precision = "int", min = -2^31, max = 2^31 - 1)), 4)
    expect_equal(pixel_type_bytes(list(precision = "int", min = 0, max = 2^40)), 8)
    expect_equal(pixel_type_bytes(list(precision = "float")), 4)
    expect_equal(pixel_type_bytes(list(precision = "double")), 8)
  })

  it("snaps grids to the resolution", {
    g <- snap_grid(c(0.05, 0.05, 0.95, 0.95), 0.1)
    expect_equal(g$xmin, 0)
    expect_equal(g$ymax, 1)
    expect_equal(c(g$width, g$height), c(10L, 10L))
  })
})

describe("resolve_region()", {
  skip_if_not_installed("sf")
  skip_if_not_installed("terra")

  it("handles boxes, sf and terra objects", {
    r <- resolve_region(c(-4, 40, -3, 41))
    expect_equal(r$crs, "EPSG:4326")
    expect_equal(r$bbox, c(-4, 40, -3, 41))
    poly <- sf::st_as_sfc(sf::st_bbox(c(xmin = 400000, ymin = 4400000, xmax = 410000, ymax = 4410000), crs = 25830))
    expect_equal(resolve_region(poly)$crs, "EPSG:25830")
    expect_equal(resolve_region(terra::ext(0, 1, 2, 3))$bbox, c(0, 2, 1, 3))
    v <- terra::vect(poly)
    expect_equal(resolve_region(v)$crs, "EPSG:25830")
    expect_error(resolve_region("nope"), "Cannot use")
    expect_error(resolve_region(c(1, 1, 1, 2)), "empty or invalid")
  })

  it("reprojects the box to the target CRS", {
    r <- resolve_region(c(-4, 40, -3, 41), crs = "EPSG:25830")
    expect_equal(r$crs, "EPSG:25830")
    expect_gt(r$bbox[1], 300000)
    expect_lt(r$bbox[1], 500000)
  })

  it("converts scale to resolution", {
    expect_equal(scale_to_resolution(111319.49079327357, "EPSG:4326"), 1)
    expect_equal(scale_to_resolution(30, "EPSG:25830"), 30)
  })
})

describe("gee_as_terra()", {
  skip_if_not_installed("sf")
  skip_if_not_installed("terra")

  mock_pixels <- function(nbands = 1) {
    function(req) {
      body <- request_json(req)
      switch(endpoint_of(req),
        "value:compute" = band_meta_response(paste0("b", seq_len(nbands))),
        "image:computePixels" = httr2::response(
          status_code = 200,
          headers = list(`Content-Type` = "image/tiff"),
          body = fake_geotiff(body, nbands)
        ),
        stop("unexpected request ", req$url)
      )
    }
  }

  it("downloads a single chunk", {
    local_gee_session()
    httr2::local_mocked_responses(mock_pixels(2))
    r <- gee_as_terra(gee_image("X"), region = c(0, 0, 1, 1), resolution = 0.1, quiet = TRUE)
    expect_s4_class(r, "SpatRaster")
    expect_equal(dim(r), c(10, 10, 2))
    expect_equal(names(r), c("b1", "b2"))
    expect_true(terra::same.crs(r, "EPSG:4326"))
    expect_equal(as.vector(terra::ext(r)), c(xmin = 0, xmax = 1, ymin = 0, ymax = 1))
  })

  it("assembles several chunks into the same raster", {
    local_gee_session()
    httr2::local_mocked_responses(mock_pixels())
    single <- gee_as_terra(gee_image("X"), region = c(0, 0, 1, 1), resolution = 0.01, quiet = TRUE)
    withr::local_options(gee4r.max_request_mb = 8 * 30^2 / 1024^2)
    requests <- 0
    httr2::local_mocked_responses(function(req) {
      if (endpoint_of(req) == "image:computePixels") requests <<- requests + 1
      mock_pixels()(req)
    })
    multi <- gee_as_terra(gee_image("X"), region = c(0, 0, 1, 1), resolution = 0.01, quiet = TRUE)
    expect_gt(requests, 1)
    expect_equal(dim(multi), dim(single))
    expect_equal(terra::values(multi), terra::values(single))
  })

  it("selects bands, sets NA values and writes files", {
    local_gee_session()
    bodies <- list()
    httr2::local_mocked_responses(function(req) {
      bodies[[length(bodies) + 1]] <<- request_json(req)
      mock_pixels()(req)
    })
    out <- withr::local_tempfile(fileext = ".tif")
    r <- gee_as_terra(
      gee_image("X"), region = c(0, 0, 1, 1), scale = 11131.949079327357,
      bands = "b1", na_value = -9999, file = out, quiet = TRUE
    )
    expect_true(file.exists(out))
    expect_equal(normalizePath(terra::sources(r)), normalizePath(out))
    expect_equal(dim(r)[1:2], c(10, 10))
    px <- bodies[[2]]
    expect_equal(px$fileFormat, "GEO_TIFF")
    expect_equal(px$grid$crsCode, "EPSG:4326")
    fns <- vapply(px$expression$values, function(v) v$functionInvocationValue$functionName %||% "", "")
    expect_true("Image.unmask" %in% fns)
    expect_error(
      gee_as_terra(gee_image("X"), region = c(0, 0, 1, 1), scale = 10, file = out, quiet = TRUE),
      "already exists"
    )
  })

  it("validates input", {
    local_gee_session()
    expect_error(gee_as_terra(gee_image("X"), c(0, 0, 1, 1)), "scale")
    expect_error(gee_as_terra(gee_number(1), c(0, 0, 1, 1), scale = 10), "Image")
  })
})

describe("gee_as_terra() with an image collection", {
  skip_if_not_installed("sf")
  skip_if_not_installed("terra")

  # Image "a" has the values of fake_geotiff(); the others add 1000.
  mock_collection <- function(images, env = parent.frame()) {
    seen <- new.env()
    seen$pixels <- 0
    httr2::local_mocked_responses(function(req) {
      body <- request_json(req)
      if (endpoint_of(req) == "value:compute") {
        return(httr2::response_json(body = list(result = lapply(images, function(im) {
          types <- lapply(im$names, function(n) list(type = "PixelType", precision = "float"))
          im$types <- stats::setNames(types, im$names)
          im$names <- as.list(im$names)
          Filter(Negate(is.null), im)
        }))))
      }
      seen$pixels <- seen$pixels + 1
      # The image id is a constant of the expression (filter by system:index).
      txt <- jsonlite::toJSON(body$expression, auto_unbox = TRUE)
      id <- Filter(function(id) grepl(paste0('"', id, '"'), txt, fixed = TRUE), vapply(images, `[[`, "", "id"))
      im <- images[[match(id, vapply(images, `[[`, "", "id"))]]
      raw <- fake_geotiff(body, length(im$names))
      if (id != "img_a") {
        f <- withr::local_tempfile(fileext = ".tif")
        g <- withr::local_tempfile(fileext = ".tif")
        writeBin(raw, f)
        terra::writeRaster(terra::rast(f) + 1000, g, datatype = "FLT8S")
        raw <- readBin(g, "raw", file.size(g))
      }
      httr2::response(status_code = 200, headers = list(`Content-Type` = "image/tiff"), body = raw)
    }, env = env)
    seen
  }
  img <- function(id, names = "b1", date = 1719831600000) list(id = id, names = names, date = date)
  region <- c(0, 0, 1, 1)
  col <- gee_image_collection("X")

  it("returns one layer per image and band, with dates", {
    local_gee_session()
    mock_collection(list(img("img_a", c("b1", "b2")), img("img_b", date = 1719918000000)))
    r <- gee_as_terra(col, region, resolution = 0.1, quiet = TRUE)
    expect_equal(names(r), c("img_a_b1", "img_a_b2", "img_b_b1"))
    expect_equal(
      terra::time(r),
      as.POSIXct(c("2024-07-01 11:00:00", "2024-07-01 11:00:00", "2024-07-02 11:00:00"), tz = "UTC")
    )
    v <- terra::values(r)
    expect_equal(unname(v[, 3]), unname(v[, 1]) + 1000)
  })

  it("keeps chunks with their image and writes files", {
    local_gee_session()
    images <- list(img("img_a"), img("img_b"))
    mock_collection(images)
    single <- gee_as_terra(col, region, resolution = 0.02, quiet = TRUE)
    withr::local_options(gee4r.max_request_mb = 4 * 20^2 / 1024^2)
    seen <- mock_collection(images)
    out <- withr::local_tempfile(fileext = ".tif")
    multi <- gee_as_terra(col, region, resolution = 0.02, file = out, quiet = TRUE)
    expect_gt(seen$pixels, 2)
    expect_equal(terra::values(multi), terra::values(single))
    saved <- terra::rast(out)
    expect_equal(names(saved), names(single))
    expect_equal(terra::time(saved), terra::time(single))
  })

  it("applies bands and na_value to every image", {
    local_gee_session()
    mock_collection(list(img("img_a"), img("img_b")))
    r <- gee_as_terra(col, region, resolution = 0.1, bands = "b1", na_value = -9999, quiet = TRUE)
    expect_equal(terra::NAflag(r), c(-9999, -9999))
  })

  it("leaves dates unset when an image has none", {
    local_gee_session()
    mock_collection(list(img("img_a"), img("img_b", date = NULL)))
    expect_message(
      expect_message(
        r <- gee_as_terra(col, region, resolution = 0.1),
        "2 images, 2 layers"
      ),
      "1 of 2 images"
    )
    expect_true(all(is.na(terra::time(r))))
  })

  it("rejects empty collections and repeated ids", {
    local_gee_session()
    mock_collection(list())
    expect_error(gee_as_terra(col, region, scale = 10), "no images")
    mock_collection(list(img("img_a"), img("img_a")))
    expect_error(gee_as_terra(col, region, scale = 10), "img_a")
  })
})

describe("gee_bounds()", {
  it("computes the lon/lat box of objects on the server", {
    local_gee_session()
    httr2::local_mocked_responses(function(req) {
      httr2::response_json(body = list(result = list(
        type = "Polygon",
        coordinates = list(list(list(-4, 40), list(-3, 40), list(-3, 41), list(-4, 41), list(-4, 40)))
      )))
    })
    expect_equal(gee_bounds(gee_image("X")), c(-4, 40, -3, 41))
    expect_equal(gee_bounds(gee_feature_collection("T")), c(-4, 40, -3, 41))
    expect_equal(gee_bounds(gee_geometry_point(c(1, 2))), c(-4, 40, -3, 41))
    expect_equal(gee_bounds(gee_feature(gee_geometry_point(c(1, 2)))), c(-4, 40, -3, 41))
    expect_error(gee_bounds(gee_number(1)), "Cannot compute")
  })
})
