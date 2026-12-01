describe("gee_call()", {
  it("accepts positional, API and snake_case argument names", {
    a <- gee_call("Image.select", "X", list("B1"))
    b <- gee_call("Image.select", input = "X", bandSelectors = list("B1"))
    c <- gee_call("Image.select", "X", band_selectors = list("B1"))
    expect_equal(gee_serialize(a), gee_serialize(b))
    expect_equal(gee_serialize(a), gee_serialize(c))
    expect_equal(gee_type(a), "Image")
  })

  it("validates arguments", {
    expect_error(gee_call("Image.select", "X"), "Required argument")
    expect_error(gee_call("Image.select", "X", list("B1"), list("a"), 1), "Too many arguments")
    expect_error(gee_call("Image.select", "X", list("B1"), foo = 1), "unknown argument")
    expect_error(gee_call("Image.select", "X", input = "Y", list("B1")), "more than once")
    expect_error(gee_call("Image.doesNotExist", "X"), "Unknown Earth Engine algorithm")
  })

  it("drops explicit NULL arguments", {
    a <- gee_call("Image.select", "X", list("B1"), NULL)
    expect_equal(gee_serialize(a), gee_serialize(gee_call("Image.select", "X", list("B1"))))
  })

  it("warns once for deprecated algorithms", {
    expect_warning(gee_call("Reducer.and"), "deprecated")
  })
})

describe("result types", {
  it("keep the class of collections and elements", {
    ic <- gee_image_collection("X")
    expect_equal(gee_type(gee_collection_filter(ic, gee_filter_eq("a", 1))), "ImageCollection")
    expect_equal(gee_type(gee_collection_limit(ic, 2)), "ImageCollection")
    expect_equal(gee_type(gee_element_set(gee_image("X"), "a", 1)), "Image")
    expect_equal(gee_type(gee_invoke("Collection.first", collection = ic)), "Element")
    expect_equal(gee_type(gee_collection_first(ic)), "Image")
  })
})

describe("generated functions", {
  it("require their mandatory arguments", {
    expect_error(gee_image_select(), "absent")
    expect_error(gee_image_normalized_difference(), "absent")
  })

  it("call the matching algorithm", {
    nd <- gee_image_normalized_difference("X", c("B8", "B4"))
    expect_equal(nd@node$fn, "Image.normalizedDifference")
    expect_equal(gee_type(gee_image_collection_median("IC")), "Image")
    expect_equal(gee_image_collection_median("IC")@node$fn, "reduce.median")
  })
})

describe("gee_algorithms()", {
  it("lists algorithms with their R functions", {
    algs <- gee_algorithms("^Image\\.select$")
    expect_s3_class(algs, "data.frame")
    expect_equal(algs$r_function, "gee_image_select")
    expect_false(any(gee_algorithms()$name %in% gee_algorithms(hidden = TRUE)$name[0]))
    expect_gt(nrow(gee_algorithms(hidden = TRUE)), nrow(gee_algorithms()))
  })
})

describe("parse_algorithms()", {
  it("converts the REST response", {
    resp <- list(algorithms = list(list(
      name = "algorithms/New.thing",
      returnType = "Image",
      arguments = list(list(argumentName = "input", type = "Image"))
    )))
    algs <- parse_algorithms(resp)
    expect_named(algs, "New.thing")
    expect_equal(algs[[1]]$args[[1]]$name, "input")
    expect_false(algs[[1]]$args[[1]]$optional)
  })

  it("lets gee_call() use algorithms missing from the snapshot", {
    local_gee_session()
    .gee_env$live_algorithms <- parse_algorithms(list(algorithms = list(list(
      name = "algorithms/Image.brandNew",
      returnType = "Image",
      arguments = list(list(argumentName = "input", type = "Image"))
    ))))
    out <- gee_call("Image.brandNew", "X")
    expect_equal(gee_type(out), "Image")
    expect_equal(out@node$args$input@node$fn, "Image.load")
  })
})
