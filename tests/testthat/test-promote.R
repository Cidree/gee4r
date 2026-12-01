describe("gee_promote()", {
  it("promotes values to images and collections", {
    expect_equal(gee_promote("X", "Image")@node$fn, "Image.load")
    expect_equal(gee_promote(1, "Image<unknown bands>")@node$fn, "Image.constant")
    expect_equal(gee_promote("X", "ImageCollection")@node$fn, "ImageCollection.load")
    expect_equal(gee_promote("X", "FeatureCollection")@node$fn, "Collection.loadTable")
  })

  it("keeps values of the right type", {
    img <- gee_image("X")
    expect_identical(gee_promote(img, "Image"), img)
    expect_identical(gee_promote("a", "String"), "a")
    expect_identical(gee_promote(2, "Float"), 2)
    expect_null(gee_promote(NULL, "Image"))
  })

  it("promotes geometries and features", {
    g <- gee_promote(c(0, 0, 1, 1), "Geometry")
    expect_equal(gee_type(g), "Geometry")
    expect_equal(g@node$fn, "GeometryConstructors.Polygon")
    f <- gee_promote(gee_geometry_point(c(1, 2)), "Element")
    expect_equal(gee_type(f), "Feature")
    fc <- gee_image_collection("X")
    expect_equal(gee_promote(gee_feature_collection("T"), "Geometry")@node$fn, "Collection.geometry")
    expect_equal(gee_type(gee_promote(fc, "Collection")), "ImageCollection")
    expect_error(gee_promote(1, "Element"), "Cannot convert")
  })

  it("promotes R functions to Earth Engine functions", {
    f <- gee_promote(function(x) x, "Algorithm")
    expect_equal(gee_type(f), "Function")
    expect_equal(f@node$kind, "function")
    expect_equal(f@node$arg_names, "_MAPPING_VAR_0_0")
    expect_error(gee_promote("Image.add", "Algorithm"), "Expected a function")
  })

  it("promotes to other registered types", {
    expect_equal(gee_promote("mean", "Reducer")@node$fn, "Reducer.mean")
    expect_error(gee_promote("nope", "Reducer"), "Unknown algorithm")
    expect_equal(gee_promote("EPSG:4326", "Projection")@node$fn, "Projection")
    arr <- gee_promote(gee_list(c(1, 2)), "Array")
    expect_equal(arr@node$fn, "Array")
    expect_equal(gee_type(gee_promote(gee_cast(gee_number(1), "ComputedObject"), "Kernel")), "Kernel")
    expect_identical(gee_promote(list(a = 1), "Dictionary"), list(a = 1))
    expect_equal(gee_promote("2024-01-01", "Date")@node$fn, "Date")
  })
})

describe("gee_function()", {
  it("rejects functions with ... and wrong arities", {
    expect_error(gee_function(function(...) 1), "cannot use")
    expect_error(gee_function(function(x) x, arg_types = c("Image", "Image")), "must take 2")
    expect_error(gee_function(function(x) NULL), "must return a value")
  })
})
