describe("to_snake() and to_camel()", {
  it("convert API names", {
    expect_equal(to_snake("normalizedDifference"), "normalized_difference")
    expect_equal(to_snake("ImageCollection"), "image_collection")
    expect_equal(to_snake("SNIC"), "snic")
    expect_equal(to_snake("GMeans"), "g_means")
    expect_equal(to_snake("HSVToRGB"), "hsv_to_rgb")
    expect_equal(to_snake("log10"), "log10")
    expect_equal(to_camel("band_selectors"), "bandSelectors")
    expect_equal(to_camel("max_error"), "maxError")
  })
})

describe("sort_keys()", {
  it("sorts by code point, independent of the locale", {
    expect_equal(sort_keys(c("b", "B", "a", "_x")), c("B", "_x", "a", "b"))
    expect_equal(sort_keys(character()), character())
  })
})
