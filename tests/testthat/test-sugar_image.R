describe("gee_image_clip()", {
  it("converts bounding boxes and spatial objects to geometries", {
    dem <- gee_image("USGS/SRTMGL1_003")
    out <- gee_image_clip(dem, c(-3.9, 40.3, -3.5, 40.6))
    expect_equal(out@node$fn, "Image.clip")
    expect_true(gee_is(out@node$args$geometry, "Geometry"))
    expect_true(gee_is(out, "Image"))

    skip_if_not_installed("sf")
    bb <- sf::st_bbox(c(xmin = -3.9, ymin = 40.3, xmax = -3.5, ymax = 40.6), crs = 4326)
    expect_true(gee_is(gee_image_clip(dem, bb)@node$args$geometry, "Geometry"))
  })

  it("passes Earth Engine geometries and features unchanged", {
    dem <- gee_image("USGS/SRTMGL1_003")
    geom <- gee_geometry_point(c(-3.7, 40.4))
    expect_identical(gee_image_clip(dem, geom)@node$args$geometry, geom)
    feat <- gee_feature(geom)
    expect_identical(gee_image_clip(dem, feat)@node$args$geometry, feat)
  })

  it("is used by the $clip() method and serializes like the Python client", {
    dem <- gee_image("USGS/SRTMGL1_003")
    geom <- gee_geometry_point(c(-3.7, 40.4))
    expect_identical(
      gee_serialize(dem$clip(geom)),
      gee_serialize(gee_invoke("Image.clip", input = dem, geometry = geom))
    )
    expect_identical(
      gee_serialize(dem$clip(c(0, 0, 1, 1))),
      gee_serialize(gee_image_clip(dem, c(0, 0, 1, 1)))
    )
  })

  it("requires both arguments", {
    expect_error(gee_image_clip(), "absent")
    expect_error(gee_image_clip(gee_image("X")), "absent")
  })
})

describe("gee_image_expression()", {
  it("returns an Image applying the parsed expression", {
    a <- gee_image("A")
    out <- gee_image_expression(a, "NIR * 2", list(NIR = a))
    expect_true(gee_is(out, "Image"))
    expect_true(is_gee(out@node$fn))
    expect_named(out@node$args, c("DEFAULT_EXPRESSION_IMAGE", "NIR"))
  })

  it("validates its arguments", {
    a <- gee_image("A")
    expect_error(gee_image_expression(a, 1), "string")
    expect_error(gee_image_expression(a, "x", list(1)), "unique names")
    expect_error(gee_image_expression(a, "x", list(x = 1, x = 2)), "unique names")
    expect_error(gee_image_expression(gee_number(1), "x"))
  })
})
