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

# Mocks for maps, bounds, collection listings and percentiles. The bodies of
# the value:compute requests are kept in `$bodies`.
local_map_mocks <- function(stats = list(list(b_p2 = 10, b_p98 = 200)), images = NULL, env = parent.frame()) {
  seen <- new.env()
  seen$bodies <- list()
  httr2::local_mocked_responses(function(req) {
    if (endpoint_of(req) == "maps") return(mock_maps(req))
    text <- as.character(jsonlite::toJSON(request_json(req), auto_unbox = TRUE))
    seen$bodies <- c(seen$bodies, text)
    if (grepl("Reducer.percentile", text, fixed = TRUE)) {
      httr2::response_json(body = list(result = stats))
    } else if (grepl("Collection.toList", text, fixed = TRUE)) {
      httr2::response_json(body = list(result = images))
    } else {
      mock_maps(req)
    }
  }, env = env)
  seen
}

fake_image <- function(id, date = NULL) {
  out <- list(id = id, names = list("b"), types = list(b = list(type = "PixelType", precision = "float")))
  if (!is.null(date)) out$date <- as.numeric(as.POSIXct(date, tz = "UTC")) * 1000
  out
}

describe("classes", {
  classes <- data.frame(value = c(10, 95), color = c("darkgreen", "#00cf75"), label = c("Trees (<5m)", "Mangroves"))

  it("numbers the classes and draws each one with its color", {
    v <- visualize_for_map(gee_image("X"), list(bands = "Map", classes = classes, opacity = 0.5))
    expect_equal(v@node$fn, "Image.visualize")
    expect_equal(v@node$args[c("min", "max", "opacity")], list(min = 0, max = 1, opacity = 0.5))
    expect_equal(unlist(v@node$args$palette), c("006400", "00cf75"))
    expect_null(v@node$args$bands)
    json <- as.character(jsonlite::toJSON(gee_encode(v), auto_unbox = TRUE))
    expect_match(json, '"functionName":"Image.remap"', fixed = TRUE)
    expect_match(json, "[10,95]", fixed = TRUE)
    expect_match(json, "[0,1]", fixed = TRUE)
    one <- visualize_for_map(gee_image("X"), list(classes = classes[1, ]))
    expect_equal(one@node$args$max, 1)
  })

  it("adds a legend with the labels, or the values without labels", {
    skip_if_not_installed("mapgl")
    local_gee_session()
    httr2::local_mocked_responses(mock_maps)
    m <- gee_map(gee_image("X"), vis = list(classes = classes), name = "Cover", legend = TRUE)
    expect_match(m$x$legend_html, ">Cover</h2>.*#006400.*>Trees \\(&lt;5m\\)<.*#00cf75.*>Mangroves<")
    expect_match(m$x$legend_html, 'data-layer-id="Cover"', fixed = TRUE)
    m <- gee_map(gee_image("X"), vis = list(classes = classes[c("value", "color")]), legend = TRUE)
    expect_match(m$x$legend_html, ">10</span>.*>95</span>")
  })

  it("validates the classes", {
    draw <- function(...) visualize_for_map(gee_image("X"), list(...))
    expect_error(draw(classes = c(a = 1)), "data frame")
    expect_error(draw(classes = classes["value"]), "data frame")
    expect_error(draw(classes = classes[0, ]), "data frame")
    expect_error(draw(classes = classes[c(1, 1), ]), "unique numbers")
    expect_error(draw(classes = transform(classes, color = NA)), "missing")
    expect_error(draw(classes = classes, min = 0, palette = "red"), "not both")
    expect_error(draw(classes = classes, bands = c("a", "b")), "one band")
    expect_error(
      stretch_vis(list(gee_image("X")), list(stretch = "percentile", classes = classes)),
      "not both"
    )
  })
})

describe("percentile stretch", {
  it("replaces stretch by one range for all the bands", {
    local_gee_session()
    seen <- local_map_mocks(list(list(B4_p2 = 100, B4_p98 = 900, B3_p2 = 50, B3_p98 = 800)))
    vis <- stretch_vis(
      list(gee_image("X")), list(bands = c("B4", "B3"), stretch = "percentile"), c(0, 0, 1, 1)
    )
    expect_equal(vis, list(bands = c("B4", "B3"), min = 50, max = 900))
    # A region makes the request of the bounds unnecessary
    expect_length(seen$bodies, 1)
  })

  it("uses the bounds of the image without region", {
    local_gee_session()
    seen <- local_map_mocks()
    vis <- stretch_vis(list(gee_image("X")), list(stretch = "percentile"))
    expect_equal(vis, list(min = 10, max = 200))
    expect_length(seen$bodies, 2)
  })

  it("leaves vis unchanged without stretch", {
    vis <- list(min = 0, max = 1)
    expect_identical(stretch_vis(list(gee_image("X")), vis), vis)
  })

  it("reads the area of `center` once in gee_map()", {
    skip_if_not_installed("mapgl")
    local_gee_session()
    seen <- local_map_mocks()
    m <- gee_map(gee_image("X"), vis = list(stretch = "percentile"))
    expect_length(seen$bodies, 2)
    expect_equal(unlist(m$x$fitBounds$bounds), c(-4, 40, -3, 41))
  })

  it("fails with wrong parameters or no usable data", {
    local_gee_session()
    stretch <- function(vis, x = gee_image("X")) gee_tile_url(x, vis, region = c(0, 0, 1, 1))
    expect_error(stretch(list(stretch = "sigma")), "percentile")
    expect_error(stretch(list(stretch = "percentile", min = 0)), "not both")
    expect_error(stretch(list(stretch = "percentile"), gee_feature_collection("T")), "for features")
    local_map_mocks(list(list(a_p2 = 1, a_p98 = 2, b_p2 = 1, b_p98 = 2)))
    expect_error(stretch(list(stretch = "percentile")), "needs .*bands")
    local_map_mocks(list(list(b_p2 = NULL, b_p98 = NULL)))
    expect_error(stretch(list(stretch = "percentile")), "no data")
    local_map_mocks(list(list(b_p2 = 1, b_p98 = 1)))
    expect_error(stretch(list(stretch = "percentile")), "single value")
  })
})

describe("legend = TRUE", {
  skip_if_not_installed("mapgl")

  it("adds a legend with the palette and range of vis", {
    local_gee_session()
    httr2::local_mocked_responses(mock_maps)
    vis <- list(min = 0, max = 1675, palette = c("white", "darkgreen"))
    m <- gee_map(gee_image("X"), vis = vis, name = "dem", legend = TRUE)
    html <- m$x$legend_html
    expect_match(html, "#ffffff, #006400")
    expect_match(html, ">0</span>")
    expect_match(html, ">1675</span>")
    expect_match(html, ">dem</h2>")
    expect_match(html, "data-layer-id=\"dem\"")
    # Legends add up
    m <- gee_add_layer(m, gee_image("Y"), vis = c(vis, bands = "B1"), legend = TRUE)
    expect_match(m$x$legend_html, ">dem</h2>.*>B1</h2>")
    expect_null(gee_map(gee_image("X"), vis = vis)$x$legend_html)
  })

  it("shows the range of the stretch", {
    local_gee_session()
    local_map_mocks()
    m <- gee_map(gee_image("X"), vis = list(stretch = "percentile", palette = "red"), legend = TRUE)
    expect_match(m$x$legend_html, ">10</span>.*>200</span>")
    expect_match(m$x$legend_html, "#ff0000, #ff0000")
  })

  it("needs a palette and a range", {
    local_gee_session()
    httr2::local_mocked_responses(mock_maps)
    legend <- function(vis, x = gee_image("X")) gee_map(x, vis = vis, legend = TRUE)
    expect_error(legend(list(min = 0, max = 1)), "palette")
    expect_error(legend(list(palette = "red")), "palette")
    expect_error(legend(list(color = "red"), gee_feature_collection("T")), "needs an image")
    expect_error(gee_map(gee_image("X"), legend = NA), "legend")
  })
})

describe("gee_map_collection()", {
  skip_if_not_installed("mapgl", "0.5.2")

  it("adds one layer per image and shows the first one", {
    local_gee_session()
    local_map_mocks(
      stats = list(list(b_p2 = 10, b_p98 = 200), list(b_p2 = 5, b_p98 = 100)),
      images = list(fake_image("i1", "2024-01-01"), fake_image("i2", "2024-02-01"))
    )
    m <- gee_map_collection(
      gee_image_collection("X"),
      vis = list(stretch = "percentile", palette = c("white", "red")), legend = TRUE
    )
    expect_equal(vapply(m$x$layers, `[[`, "", "id"), c("2024-01-01", "2024-02-01"))
    expect_equal(vapply(m$x$layers, \(l) l$layout$visibility, ""), c("visible", "none"))
    expect_equal(m$x$layers_control$mode, "single")
    expect_match(m$x$legend_html, ">5</span>.*>200</span>")
    expect_equal(unlist(m$x$fitBounds$bounds), c(-4, 40, -3, 41))
  })

  it("names layers by date and id", {
    images <- list(
      fake_image("a", "2024-01-01"), fake_image("b", "2024-01-01"),
      fake_image("c", "2024-01-02"), fake_image("d"), fake_image("e")
    )
    expect_equal(
      collection_layer_names(images),
      c("2024-01-01 (a)", "2024-01-01 (b)", "2024-01-02", "d", "e")
    )
  })

  it("limits the number of images", {
    local_gee_session()
    local_map_mocks(images = list(fake_image("i1"), fake_image("i2")))
    expect_warning(
      m <- gee_map_collection(gee_image_collection("X"), center = FALSE, max_images = 1),
      "only the first 1"
    )
    expect_length(m$x$layers, 1)
  })

  it("validates its inputs", {
    local_gee_session()
    expect_error(gee_map_collection(gee_image("X")), "ImageCollection")
    expect_error(gee_map_collection(gee_image_collection("X"), max_images = 0), "positive")
    expect_error(gee_map_collection(gee_image_collection("X"), legend = NA), "legend")
    local_map_mocks(images = list())
    expect_error(gee_map_collection(gee_image_collection("X")), "no images")
  })
})

describe("gee_add_terrain()", {
  skip_if_not_installed("mapgl")

  it("adds the elevations as PNG tiles and sets the terrain", {
    local_gee_session()
    bodies <- list()
    httr2::local_mocked_responses(function(req) {
      bodies[[length(bodies) + 1]] <<- request_json(req)
      httr2::response_json(body = list(name = "projects/test-project/maps/abc-123"))
    })
    m <- mapgl::maplibre() |> gee_add_terrain(gee_image("X"), exaggeration = 2)
    expect_length(bodies, 1)
    expect_equal(bodies[[1]]$fileFormat, "PNG")
    src <- m$x$sources[[1]]
    expect_equal(src$type, "raster-dem")
    expect_equal(m$x$terrain, list(source = src$id, exaggeration = 2))
    # The browser reads the tiles from an inline TileJSON
    expect_match(src$url, "^data:application/json,")
    tilejson <- jsonlite::parse_json(utils::URLdecode(sub("^data:application/json,", "", src$url)))
    expect_match(tilejson$tiles[[1]], "maps/abc-123/tiles/{z}/{x}/{y}", fixed = TRUE)

    # A second terrain replaces the first one
    m <- gee_add_terrain(m, gee_image_collection("Y"))
    expect_equal(m$x$terrain$source, m$x$sources[[2]]$id)
    expect_false(m$x$sources[[2]]$id == src$id)
  })

  it("validates its arguments", {
    local_gee_session()
    m <- mapgl::maplibre()
    expect_error(gee_add_terrain(gee_image("X"), gee_image("X")), "map")
    expect_error(gee_add_terrain(structure(list(), class = "maplibre_proxy"), gee_image("X")), "map")
    expect_error(gee_add_terrain(m, gee_feature_collection("T")), "Image")
    expect_error(gee_add_terrain(m, gee_image("X"), exaggeration = 0), "exaggeration")
  })

  it("keeps the tilt and rotation of maps when zooming", {
    local_gee_session()
    m <- gee_map(center = c(0, 0, 1, 1), pitch = 60, bearing = 20)
    expect_equal(m$x$fitBounds$options$pitch, 60)
    expect_equal(m$x$fitBounds$options$bearing, 20)
  })
})
