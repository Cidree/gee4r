describe("printing", {
  it("shows the type and the expression without server calls", {
    img <- gee_image("USGS/SRTMGL1_003") |> gee_image_select("elevation")
    out <- format(img)
    expect_equal(out[1], "<gee Image>")
    expect_match(paste(out, collapse = " "), "Image.load\\(id = \"USGS/SRTMGL1_003\"\\)")
    expect_output(print(img), "<gee Image>")
  })

  it("formats constants, functions and long expressions", {
    expect_match(deparse_gee(gee_dictionary(list(a = 1, b = TRUE))), "\\{a: 1, b: true\\}")
    expect_match(deparse_gee(gee_list(1:10)), "\\.\\.\\.\\]")
    expect_equal(deparse_gee(NULL), "null")
    expect_equal(deparse_gee(NA), "null")
    expect_equal(deparse_gee(as.Date("2024-01-01")), "\"2024-01-01\"")
    expect_equal(deparse_gee(mean), "<function>")
    f <- gee_function(function(x) gee_number(x)$add(1))
    expect_match(deparse_gee(f), "^function\\(_MAPPING_VAR_0_0\\)")
    x <- gee_number(1)
    for (i in 1:40) x <- x$add(i)
    expect_lte(length(format(x)), 5)
    expect_match(deparse_gee(x), "\\.\\.\\.")
  })
})
