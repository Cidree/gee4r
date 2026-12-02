describe("gee_collection_sort()", {
  it("keeps the collection type and validates its arguments", {
    ic <- gee_image_collection("COPERNICUS/S2_SR_HARMONIZED")
    expect_true(gee_is(gee_collection_sort(ic, "CLOUDY_PIXEL_PERCENTAGE"), "ImageCollection"))
    fc <- gee_feature_collection("USDOS/LSIB_SIMPLE/2017")
    expect_true(gee_is(fc$sort("country_na"), "FeatureCollection"))
    expect_error(gee_collection_sort(ic, 1), "string")
    expect_error(gee_collection_sort(ic, "a", ascending = "yes"), "TRUE")
  })
})

describe("gee_feature_collection_select()", {
  it("returns a FeatureCollection and is the $select() method", {
    fc <- gee_feature_collection("USDOS/LSIB_SIMPLE/2017")
    out <- gee_feature_collection_select(fc, "country_na")
    expect_true(gee_is(out, "FeatureCollection"))
    expect_identical(gee_serialize(fc$select("country_na")), gee_serialize(out))
  })

  it("requires a selector and a FeatureCollection", {
    fc <- gee_feature_collection("USDOS/LSIB_SIMPLE/2017")
    expect_error(gee_feature_collection_select(fc), "selector")
    expect_error(gee_feature_collection_select(gee_image("A"), "a"))
    expect_error(gee_feature_collection_select(fc, "a", retain_geometry = NA), "TRUE")
  })
})
