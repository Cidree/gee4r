image_info <- function() {
  json <- '{
    "type": "Image",
    "bands": [{
      "id": "elevation",
      "data_type": {"type": "PixelType", "precision": "int", "min": -32768, "max": 32767},
      "dimensions": [1296001, 417601],
      "crs": "EPSG:4326",
      "crs_transform": [0.000277, 0, -180.0001, 0, -0.000277, 60.0001]
    }],
    "version": 1641990767055141,
    "id": "USGS/SRTMGL1_003",
    "properties": {
      "keywords": ["dem", "elevation", "geophysical", "nasa", "srtm", "topography", "usgs"],
      "system:time_start": 950227200000,
      "system:footprint": {"type": "LinearRing", "coordinates": [[-180, -90], [180, -90], [180, 90], [-180, 90]]},
      "ratio": 0.123456789,
      "flag": true,
      "missing": null
    }
  }'
  new_gee_info(jsonlite::fromJSON(json, simplifyDataFrame = FALSE))
}

describe("print.gee_info()", {
  it("prints image metadata as a tree", {
    expect_snapshot(print(image_info(), width = 80))
  })

  it("truncates by depth and number of items", {
    info <- image_info()
    expect_snapshot(print(info, max_depth = 1, width = 80))
    coll <- new_gee_info(list(
      type = "ImageCollection", id = "A/B",
      features = rep(list(unclass(info)), 12)
    ))
    expect_snapshot(print(coll, max_depth = 2, max_items = 3, width = 80))
  })

  it("respects the options", {
    withr::local_options(gee4r.info_max_depth = 1)
    expect_length(format(image_info(), width = 80), 6)
  })

  it("prints unnamed lists and features", {
    expect_snapshot({
      print(new_gee_info(list(1, "a", list(x = 1))))
      print(new_gee_info(list(
        type = "Feature",
        geometry = list(type = "Point", coordinates = c(1, 2)),
        properties = list(a = 1, b = 2)
      )))
    })
  })

  it("truncates long lines", {
    info <- new_gee_info(list(a = strrep("x", 200), b = seq_len(100)))
    lines <- cli::ansi_nchar(format(info, width = 40))
    expect_true(all(lines <= 40))
  })

  it("validates its arguments", {
    expect_error(format(image_info(), max_depth = 0), "max_depth")
    expect_error(format(image_info(), max_items = "a"), "max_items")
  })
})

describe("gee_info subsetting", {
  it("keeps the class for lists and returns plain values otherwise", {
    info <- image_info()
    expect_s3_class(info$properties, "gee_info")
    expect_s3_class(info[["bands"]][[1]], "gee_info")
    expect_s3_class(info["id"], "gee_info")
    expect_identical(info$bands[[1]]$id, "elevation")
    expect_identical(info$id, "USGS/SRTMGL1_003")
    expect_null(info$nothing)
    expect_false(inherits(unclass(info), "gee_info"))
  })

  it("leaves non-lists untouched", {
    expect_identical(new_gee_info(3), 3)
    expect_identical(new_gee_info(c("a", "b")), c("a", "b"))
  })
})

describe("gee_view_info()", {
  it("opens lists in listviewer", {
    skip_if_not_installed("listviewer")
    widget <- gee_view_info(image_info())
    expect_s3_class(widget, "htmlwidget")
    expect_s3_class(gee_view_info(list(a = 1), mode = "code"), "htmlwidget")
  })

  it("computes Earth Engine objects first", {
    skip_if_not_installed("listviewer")
    local_gee_session()
    httr2::local_mocked_responses(function(req) {
      httr2::response_json(body = list(result = list(type = "Image", bands = list())))
    })
    expect_s3_class(gee_view_info(gee_image("X")), "htmlwidget")
  })

  it("rejects other inputs", {
    skip_if_not_installed("listviewer")
    expect_error(gee_view_info(1), "must be an Earth Engine object or a list")
    expect_error(gee_view_info(list(), mode = "x"), "mode")
  })
})
