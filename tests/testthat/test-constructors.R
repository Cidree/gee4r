describe("gee_image()", {
  it("creates images from ids, constants and lists", {
    expect_equal(gee_image("X")@node$fn, "Image.load")
    expect_equal(gee_image("X", version = 3)@node$args$version, 3)
    expect_equal(gee_image(TRUE)@node$fn, "Image.constant")
    expect_equal(gee_image(list(1, "X"))@node$fn, "Image.addBands")
    expect_equal(gee_image()@node$fn, "Image.mask")
  })

  it("casts Earth Engine objects", {
    img <- gee_image("X")
    expect_identical(gee_image(img), img)
    expect_equal(gee_type(gee_image(gee_cast(img, "Element"))), "Image")
    expect_equal(gee_image(gee_array(list(1, 2)))@node$fn, "Image.constant")
  })

  it("rejects invalid input", {
    expect_error(gee_image(new.env()), "Cannot convert")
    expect_error(gee_image(1, version = 2), "single non-empty string")
  })
})

describe("gee_image_collection()", {
  it("creates collections", {
    expect_equal(gee_image_collection("X")@node$fn, "ImageCollection.load")
    expect_equal(gee_image_collection(list("A", "B"))@node$fn, "ImageCollection.fromImages")
    expect_equal(gee_image_collection(gee_image("A"))@node$fn, "ImageCollection.fromImages")
    expect_equal(gee_image_collection(gee_list(list("A")))@node$fn, "ImageCollection.fromImages")
    expect_error(gee_image_collection(1), "Cannot convert")
  })
})

describe("gee_feature() and gee_feature_collection()", {
  it("create features", {
    f <- gee_feature(NULL, list(a = 1))
    expect_equal(f@node$fn, "Feature")
    expect_null(f@node$args$geometry)
    gj <- list(type = "Feature", id = "x1", geometry = list(type = "Point", coordinates = c(1, 2)), properties = list(a = 1))
    f2 <- gee_feature(gj)
    expect_equal(f2@node$args$metadata[["system:index"]], "x1")
    expect_error(gee_feature(gee_geometry_point(c(1, 2)), properties = 1), "named list")
  })

  it("create feature collections", {
    expect_equal(gee_feature_collection("T")@node$fn, "Collection.loadTable")
    expect_equal(gee_feature_collection("T", geometry_column = "g")@node$args$geometryColumn, "g")
    expect_equal(gee_feature_collection(gee_geometry_point(c(1, 2)))@node$fn, "Collection")
    gj <- list(type = "FeatureCollection", features = list(
      list(type = "Feature", geometry = list(type = "Point", coordinates = c(1, 2)), properties = list(a = 1))
    ))
    expect_length(gee_feature_collection(gj)@node$args$features, 1)
    expect_error(gee_feature_collection(1), "Cannot convert")
  })

  it("convert sf objects", {
    skip_if_not_installed("sf")
    pts <- sf::st_sf(
      id = 1:2,
      day = as.Date(c("2024-01-01", "2024-01-02")),
      cls = factor(c("a", "b")),
      geometry = sf::st_sfc(sf::st_point(c(1, 2)), sf::st_point(c(3, 4)), crs = 4326)
    )
    fc <- gee_feature_collection(pts)
    feats <- fc@node$args$features
    expect_length(feats, 2)
    meta <- feats[[1]]@node$args$metadata
    expect_equal(names(meta), c("cls", "day", "id"))
    expect_equal(meta$cls, "a")
    expect_equal(meta$day, 1704067200000)
    expect_equal(feats[[1]]@node$args$geometry@node$fn, "GeometryConstructors.Point")
    expect_equal(gee_feature(pts)@node$args$metadata$id, 1L)
  })
})

describe("primitive constructors", {
  it("create and cast", {
    expect_equal(gee_number(1)@node$value, 1)
    expect_error(gee_number("a"), "single number")
    expect_error(gee_string(1), "single non-empty string")
    expect_equal(gee_list(c("a", "b"))@node$value, list("a", "b"))
    expect_error(gee_list(list(a = 1)), "unnamed list")
    expect_equal(gee_dictionary()@node$value, empty_object())
    expect_error(gee_dictionary(list(1)), "named list")
    expect_equal(gee_dictionary(gee_list(list("a", 1)))@node$fn, "Dictionary")
    obj <- gee_cast(gee_number(1), "ComputedObject")
    expect_equal(gee_type(gee_number(obj)), "Number")
    expect_equal(gee_type(gee_string(obj)), "String")
    expect_equal(gee_type(gee_list(obj)), "List")
    expect_equal(gee_date(obj)@node$fn, "Date")
    expect_equal(gee_date(1000)@node$args$value, 1000)
    expect_error(gee_date(TRUE), "Cannot convert")
  })
})
