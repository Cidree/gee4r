describe("visualization parameters", {
  it("converts colors", {
    expect_equal(hex_colors("red"), "ff0000")
    expect_equal(hex_colors(c("#00FF00", "white")), list("00FF00", "ffffff"))
  })

  it("wraps images in Image.visualize", {
    img <- gee_image("X")
    expect_identical(visualize_for_map(img, list()), img)
    v <- visualize_for_map(img, list(bands = "B1", min = 0, max = 1, palette = c("white", "darkgreen")))
    expect_equal(v@node$fn, "Image.visualize")
    expect_equal(v@node$args$palette, list("ffffff", "006400"))
    expect_equal(v@node$args$bands, list("B1"))
    f <- visualize_for_map(img, list(force_rgb_output = TRUE))
    expect_true(f@node$args$forceRgbOutput)
    expect_error(visualize_for_map(img, list(colour = "red")), "Unknown visualization")
    expect_equal(visualize_for_map(gee_image_collection("X"), list())@node$fn, "ImageCollection.mosaic")
    expect_error(visualize_for_map(gee_number(1), list()), "Cannot map")
  })

  it("draws features", {
    d <- visualize_for_map(gee_feature_collection("T"), list(color = "red", point_radius = 3))
    expect_equal(d@node$fn, "Collection.draw")
    expect_equal(d@node$args$color, "ff0000")
    expect_equal(d@node$args$pointRadius, 3)
    expect_equal(visualize_for_map(gee_geometry_point(c(1, 2)), list())@node$args$color, "000000")
    expect_error(visualize_for_map(gee_feature_collection("T"), list(min = 0)), "for features")
  })
})

mock_maps <- function(req) {
  switch(endpoint_of(req),
    "maps" = {
      expect_match(req$url, "fields=name")
      expect_equal(request_json(req)$fileFormat, "AUTO_JPEG_PNG")
      httr2::response_json(body = list(name = "projects/test-project/maps/abc-123"))
    },
    "value:compute" = httr2::response_json(body = list(result = list(
      type = "Polygon",
      coordinates = list(list(list(-4, 40), list(-3, 40), list(-3, 41), list(-4, 41), list(-4, 40)))
    ))),
    stop("unexpected request ", req$url)
  )
}

describe("gee_tile_url()", {
  it("creates a map and returns the tile template", {
    local_gee_session()
    httr2::local_mocked_responses(mock_maps)
    url <- gee_tile_url(gee_image("X"), list(min = 0, max = 1))
    expect_equal(url, "https://earthengine.googleapis.com/v1/projects/test-project/maps/abc-123/tiles/{z}/{x}/{y}")
    expect_error(gee_tile_url(gee_image("X"), list(1)), "named list")
  })
})

describe("gee_add_layer() and gee_map()", {
  skip_if_not_installed("mapgl")

  it("add raster tile layers to mapgl maps", {
    local_gee_session()
    httr2::local_mocked_responses(mock_maps)
    m <- mapgl::maplibre() |>
      gee_add_layer(gee_image("X"), name = "dem", opacity = 0.5, visible = FALSE)
    src <- m$x$sources[[1]]
    expect_equal(src$id, "dem-source")
    expect_match(src$tiles[[1]], "maps/abc-123/tiles/\\{z\\}/\\{x\\}/\\{y\\}")
    layer <- m$x$layers[[1]]
    expect_equal(layer$id, "dem")
    expect_equal(layer$paint$`raster-opacity`, 0.5)
    expect_equal(layer$layout$visibility, "none")
  })

  it("creates maps centered on the object", {
    local_gee_session()
    httr2::local_mocked_responses(mock_maps)
    m <- gee_map(gee_image("X"), vis = list(min = 0, max = 1))
    expect_s3_class(m, "maplibregl")
    expect_length(m$x$layers, 1)
    expect_equal(unlist(m$x$fitBounds$bounds), c(-4, 40, -3, 41))
    m2 <- gee_map(gee_image("X"), center = c(0, 0, 1, 1))
    expect_equal(unlist(m2$x$fitBounds$bounds), c(0, 0, 1, 1))
    m3 <- gee_map(center = FALSE)
    expect_length(m3$x$layers, 0)
  })

  it("zooms to sf objects and terra extents in degrees", {
    local_gee_session()
    bb <- sf::st_bbox(c(xmin = 440000, ymin = 4470000, xmax = 450000, ymax = 4480000), crs = 25830)
    m <- gee_map(center = bb)
    bounds <- unlist(m$x$fitBounds$bounds)
    expect_true(all(abs(bounds - c(-3.7, 40.4, -3.6, 40.5)) < 0.1))
    m2 <- gee_map(center = sf::st_bbox(c(xmin = 0, ymin = 0, xmax = 1, ymax = 1)))
    expect_equal(unlist(m2$x$fitBounds$bounds), c(0, 0, 1, 1))
    skip_if_not_installed("terra")
    m3 <- gee_map(center = terra::ext(0, 2, 1, 3))
    expect_equal(unlist(m3$x$fitBounds$bounds), c(0, 1, 2, 3))
  })

  it("creates Mapbox maps", {
    local_gee_session()
    withr::local_envvar(MAPBOX_PUBLIC_TOKEN = "pk.test")
    httr2::local_mocked_responses(mock_maps)
    m <- gee_map(gee_image("X"), engine = "mapbox", center = FALSE)
    expect_s3_class(m, "mapboxgl")
    expect_length(m$x$layers, 1)
    expect_null(m$x$fitBounds)
  })

  it("zooms any mapgl map to the layer with fit = TRUE", {
    local_gee_session()
    httr2::local_mocked_responses(mock_maps)
    m <- mapgl::maplibre() |> gee_add_layer(gee_image("X"), fit = TRUE)
    expect_equal(unlist(m$x$fitBounds$bounds), c(-4, 40, -3, 41))

    # fit = FALSE (default) makes no bounds request
    httr2::local_mocked_responses(function(req) {
      if (endpoint_of(req) == "value:compute") stop("unexpected bounds request")
      mock_maps(req)
    })
    m2 <- mapgl::maplibre() |> gee_add_layer(gee_image("X"))
    expect_null(m2$x$fitBounds)
  })

  it("validates engine, center and fit", {
    local_gee_session()
    expect_error(gee_map(engine = "leaflet"), "engine")
    expect_error(gee_map(center = "Madrid"), "center")
    expect_error(gee_map(center = c(1, 2)), "center")
    expect_error(mapgl::maplibre() |> gee_add_layer(gee_image("X"), fit = NA), "fit")
  })
})
