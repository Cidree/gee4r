describe("class registry", {
  it("maps API types to classes", {
    expect_equal(gee_class_name("Image<unknown bands>"), "Image")
    expect_equal(gee_class_name("List<String>"), "List")
    expect_equal(gee_class_name("Dictionary<Object>"), "Dictionary")
    expect_equal(gee_class_name("Float"), "Number")
    expect_equal(gee_class_name("Boolean"), "Number")
    expect_equal(gee_class_name("Algorithm"), "Function")
    expect_equal(gee_class_name("Reducer"), "Reducer")
    expect_equal(gee_class_name("<any>"), "ComputedObject")
    expect_equal(gee_class_name("SomethingNew"), "ComputedObject")
  })

  it("builds the class hierarchy", {
    ic <- gee_image_collection("X")
    expect_equal(gee_class_chain(ic), c("ImageCollection", "Collection", "Element", "ComputedObject"))
    expect_true(gee_is(ic, "Element"))
    expect_false(gee_is(ic, "Image"))
    expect_false(gee_is(1, "Image"))
  })

  it("casts without adding nodes", {
    img <- gee_image("X")
    el <- gee_cast(img, "Element")
    expect_equal(gee_type(el), "Element")
    expect_identical(el@node, img@node)
  })

  it("implements isSubtype() like the Python client", {
    expect_true(gee_is_subtype("Element", "Image"))
    expect_true(gee_is_subtype("FeatureCollection", "ImageCollection"))
    expect_true(gee_is_subtype("Object", "Reducer"))
    expect_false(gee_is_subtype("Image", "Element"))
  })
})

describe("is_gee()", {
  it("detects Earth Engine objects", {
    expect_true(is_gee(gee_number(1)))
    expect_false(is_gee(1))
    expect_false(is_gee(NULL))
  })
})
