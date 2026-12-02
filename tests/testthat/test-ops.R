ser <- function(x) as.character(gee_serialize(x))

describe("arithmetic, comparison and logical operators", {
  it("builds the same expression as the generated image functions", {
    dem <- gee_image("USGS/SRTMGL1_003")
    expect_identical(ser(dem + 1), ser(gee_image_add(dem, 1)))
    expect_identical(ser(dem - 1), ser(gee_image_subtract(dem, 1)))
    expect_identical(ser(dem * 2), ser(gee_image_multiply(dem, 2)))
    expect_identical(ser(dem / 2), ser(gee_image_divide(dem, 2)))
    expect_identical(ser(dem^2), ser(gee_image_pow(dem, 2)))
    expect_identical(ser(dem %% 2), ser(gee_image_mod(dem, 2)))
    expect_identical(ser(dem %/% 2), ser(gee_image_floor(gee_image_divide(dem, 2))))
    expect_identical(ser(dem == 1), ser(gee_image_eq(dem, 1)))
    expect_identical(ser(dem != 1), ser(gee_image_neq(dem, 1)))
    expect_identical(ser(dem < 1), ser(gee_image_lt(dem, 1)))
    expect_identical(ser(dem <= 1), ser(gee_image_lte(dem, 1)))
    expect_identical(ser(dem > 1), ser(gee_image_gt(dem, 1)))
    expect_identical(ser(dem >= 1), ser(gee_image_gte(dem, 1)))
    expect_identical(ser(dem > 1 & dem < 9), ser(gee_image_and(dem > 1, dem < 9)))
    expect_identical(ser(dem < 1 | dem > 9), ser(gee_image_or(dem < 1, dem > 9)))
  })

  it("keeps the order of the arguments when the number comes first", {
    dem <- gee_image("USGS/SRTMGL1_003")
    out <- 1 - dem
    expect_true(gee_is(out, "Image"))
    expect_identical(ser(out), ser(gee_image_subtract(1, dem)))
    expect_equal(out@node$args$image1@node$fn, "Image.constant")
  })

  it("combines two images", {
    s2 <- gee_image("COPERNICUS/S2_SR_HARMONIZED/20230601T105031_20230601T105648_T30TVK")
    nir <- gee_image_select(s2, "B8")
    red <- gee_image_select(s2, "B4")
    expect_identical(
      ser((nir - red) / (nir + red)),
      ser(gee_image_divide(gee_image_subtract(nir, red), gee_image_add(nir, red)))
    )
  })

  it("handles unary operators", {
    dem <- gee_image("USGS/SRTMGL1_003")
    expect_identical(ser(-dem), ser(gee_image_multiply(dem, -1)))
    expect_identical(+dem, dem)
    expect_identical(ser(!dem), ser(gee_image_not(dem)))
  })

  it("returns numbers for numbers and images when an image is involved", {
    n <- gee_number(2)
    expect_true(gee_is(n + 1, "Number"))
    expect_identical(ser(n^3), ser(gee_number_pow(n, 3)))
    expect_identical(ser(3 > n), ser(gee_number_gt(3, n)))
    expect_identical(ser(-n), ser(gee_number_multiply(n, -1)))
    expect_true(gee_is(n * gee_image("USGS/SRTMGL1_003"), "Image"))
  })

  it("works inside functions mapped over collections", {
    col <- gee_image_collection("COPERNICUS/S2_SR_HARMONIZED")
    expect_identical(
      ser(gee_collection_map(col, \(img) img * 2 + 1)),
      ser(gee_collection_map(col, \(img) gee_image_add(gee_image_multiply(img, 2), 1)))
    )
  })

  it("rejects other types with an informative error", {
    dem <- gee_image("USGS/SRTMGL1_003")
    expect_snapshot(error = TRUE, {
      dem + gee_image_collection("COPERNICUS/S2_SR_HARMONIZED")
      gee_string("a") == "a"
      dem + c(1, 2)
      dem + "a"
    })
  })
})

describe("math functions", {
  it("builds the matching Earth Engine algorithms", {
    dem <- gee_image("USGS/SRTMGL1_003")
    expect_identical(ser(abs(dem)), ser(gee_image_abs(dem)))
    expect_identical(ser(sqrt(dem)), ser(gee_image_sqrt(dem)))
    expect_identical(ser(sign(dem)), ser(gee_image_signum(dem)))
    expect_identical(ser(ceiling(dem)), ser(gee_image_ceil(dem)))
    expect_identical(ser(round(dem)), ser(gee_image_round(dem)))
    expect_identical(ser(cos(dem)), ser(gee_image_cos(dem)))
    expect_identical(ser(exp(gee_number(1))), ser(gee_number_exp(gee_number(1))))
  })

  it("handles logarithms in any base", {
    dem <- gee_image("USGS/SRTMGL1_003")
    expect_identical(ser(log(dem)), ser(gee_image_log(dem)))
    expect_identical(ser(log10(dem)), ser(gee_image_log10(dem)))
    expect_identical(ser(log(dem, 10)), ser(gee_image_log10(dem)))
    expect_identical(ser(log(dem, 2)), ser(gee_image_divide(gee_image_log(dem), log(2))))
    expect_identical(ser(log2(dem)), ser(gee_image_divide(gee_image_log(dem), log(2))))
    expect_identical(ser(log1p(dem)), ser(gee_image_log(gee_image_add(dem, 1))))
  })

  it("rejects unsupported functions and arguments", {
    dem <- gee_image("USGS/SRTMGL1_003")
    expect_identical(ser(round(dem, 0)), ser(gee_image_round(dem)))
    expect_snapshot(error = TRUE, {
      round(dem, 2)
      trunc(dem)
      cumsum(dem)
      sqrt(gee_list(list(1, 2)))
    })
  })
})
