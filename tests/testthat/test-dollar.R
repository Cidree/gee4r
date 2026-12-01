describe("`$` methods", {
  it("produce the same expressions as the pipe functions", {
    img <- gee_image("X")
    expect_equal(
      gee_serialize(img$normalizedDifference(c("B8", "B4"))),
      gee_serialize(gee_image_normalized_difference(img, c("B8", "B4")))
    )
    expect_equal(
      gee_serialize(img$select("B1")$rename("a")),
      gee_serialize(img |> gee_image_select("B1") |> gee_image_rename("a"))
    )
  })

  it("accept camelCase and snake_case argument names", {
    img <- gee_image("X")
    a <- img$reduceRegion(reducer = "mean", scale = 30, maxPixels = 1e9)
    b <- img$reduceRegion(reducer = "mean", scale = 30, max_pixels = 1e9)
    expect_equal(gee_serialize(a), gee_serialize(b))
    ic <- gee_image_collection("X")
    expect_equal(
      gee_serialize(ic$map(function(i) i, dropNulls = TRUE)),
      gee_serialize(gee_collection_map(ic, function(i) i, drop_nulls = TRUE))
    )
  })

  it("resolve inherited and Python-style methods", {
    img <- gee_image("X")
    expect_equal(gee_type(img$set("a", 1)), "Image")
    expect_equal(img$And(img)@node$fn, "Image.and")
    expect_equal(gee_image_collection("X")$mean()@node$fn, "reduce.mean")
    expect_equal(gee_feature_collection("T")$aggregate_mean("a")@node$fn, "AggregateFeatureCollection.mean")
  })

  it("suggest close method names", {
    img <- gee_image("X")
    expect_error(img$normalisedDifference(), "Did you mean")
    expect_error(img$zzzzzzzz(), "has no method")
  })

  it("support autocompletion", {
    nms <- dollar_names_gee(gee_image("X"), "^normalized")
    expect_equal(nms, "normalizedDifference")
    expect_true("filterDate" %in% dollar_names_gee(gee_image_collection("X")))
    expect_true("getInfo" %in% dollar_names_gee(gee_number(1)))
  })
})

describe("the `gee` namespace", {
  it("calls constructors", {
    expect_equal(gee_serialize(gee$Image("X")), gee_serialize(gee_image("X")))
    expect_equal(gee$Projection("EPSG:4326")@node$fn, "Projection")
    expect_equal(gee_type(gee$Reducer(gee_cast(gee_number(1), "ComputedObject"))), "Reducer")
    expect_error(gee$Reducer(1), "cannot be called")
    expect_error(gee$NotAThing, "does not exist")
  })

  it("calls static methods and sugar", {
    expect_equal(gee$Reducer$mean()@node$fn, "Reducer.mean")
    expect_equal(gee$Image$constant(1)@node$fn, "Image.constant")
    expect_equal(gee$ImageCollection$median("X")@node$fn, "reduce.median")
    expect_equal(gee$Filter$eq("a", 1)@node$fn, "Filter.equals")
    expect_equal(gee$Geometry$Point(c(1, 2))@node$fn, "GeometryConstructors.Point")
    expect_equal(gee$Terrain$slope("X")@node$fn, "Terrain.slope")
    expect_error(gee$Reducer$nope, "does not exist")
  })

  it("exposes the algorithm tree", {
    expect_equal(gee$Algorithms$If(TRUE, 1, 2)@node$fn, "If")
    expect_equal(gee$Algorithms$Image$Segmentation$SNIC("X")@node$fn, "Image.Segmentation.SNIC")
    expect_equal(gee$Image$Segmentation$SNIC("X")@node$fn, "Image.Segmentation.SNIC")
    expect_error(gee$Algorithms$Nope, "does not exist")
  })

  it("prints and autocompletes", {
    expect_output(print(gee), "gee namespace")
    expect_output(print(gee$Reducer), "Reducer")
    expect_output(print(gee$Algorithms), "Algorithms")
    expect_true("Image" %in% utils::.DollarNames(gee, ""))
    expect_true("mean" %in% utils::.DollarNames(gee$Reducer, ""))
    expect_true("If" %in% utils::.DollarNames(gee$Algorithms, ""))
  })
})
