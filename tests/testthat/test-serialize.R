# Golden tests: gee4r must serialize expressions exactly as the Earth Engine
# Python client does. The reference JSON is produced by
# data-raw/python_golden.py; each case below builds the same expression in R.

golden <- jsonlite::read_json(test_path("fixtures", "golden.json"), simplifyVector = FALSE)

expect_golden <- function(x, case) {
  actual <- jsonlite::parse_json(gee_serialize(x), simplifyVector = FALSE)
  expect_equal(actual, golden[[case]], info = case)
}

describe("gee_serialize() matches the Python client", {
  it("encodes constants and loads", {
    expect_golden(gee_number(5), "number")
    expect_golden(gee_string("abc"), "string")
    expect_golden(gee_image("USGS/SRTMGL1_003"), "image_load")
    expect_golden(gee_image(1), "image_constant")
    expect_golden(gee_image(c(1, 2)), "image_list")
    expect_golden(gee_image(), "image_empty")
  })

  it("encodes band selection", {
    expect_golden(
      gee_image("USGS/SRTMGL1_003") |> gee_image_select("elevation") |> gee_image_rename("dem"),
      "select_rename"
    )
    expect_golden(gee_image("X") |> gee_image_select("B4", "B3", "B2"), "select_varargs")
    expect_golden(
      gee_image("X") |> gee_image_select(c("B4", "B3"), c("red", "green")),
      "select_new_names"
    )
  })

  it("deduplicates shared subexpressions", {
    img <- gee_image("A")
    expect_golden(gee_image_add(img, img), "dedupe_add")
    a <- gee_image("A") |> gee_image_select("B1")
    expect_golden(gee_image_add(a, gee_image_multiply(a, 2)), "shared_subexpression")
  })

  it("encodes dictionaries and lists", {
    expect_golden(gee_dictionary(list(b = "x", a = "x")), "dict_repeated_string")
    expect_golden(gee_dictionary(list(b = 2, a = c(1, 2), c = NULL)), "dict_constants")
    expect_golden(gee_list(list(1, gee_number(2)$add(3), "s")), "list_mixed")
    expect_golden(gee_list(c("B4", "B4")), "list_repeated_string")
  })

  it("encodes dates", {
    expect_golden(gee_date("2024-01-01"), "date_string")
    expect_golden(gee_date(as.Date("2024-01-01")), "date_datetime")
    expect_golden(gee_date(as.POSIXct("2024-01-01", tz = "UTC")), "date_datetime")
    expect_golden(gee_date("2024-01-01", tz = "Europe/Madrid"), "date_tz")
  })

  it("encodes geometries", {
    expect_golden(gee_geometry_point(c(-3.7, 40.4)), "point")
    ring <- rbind(c(0, 0), c(1, 0), c(1, 1), c(0, 0))
    expect_golden(gee_geometry_polygon(ring), "polygon")
    expect_golden(gee_geometry_polygon(list(ring)), "polygon")
    expect_golden(gee_geometry_polygon(c(0, 0, 1, 0, 1, 1, 0, 0)), "polygon")
    expect_golden(gee_geometry_polygon(ring, proj = "EPSG:3857"), "polygon_proj")
    expect_golden(gee_geometry_rectangle(c(0, 0, 1, 1)), "rectangle")
    expect_golden(gee_geometry_bbox(-4, 40, -3, 41), "bbox")
    mp <- list(
      type = "MultiPolygon",
      coordinates = list(
        list(list(c(0, 0), c(1, 0), c(1, 1), c(0, 0))),
        list(list(c(2, 2), c(3, 2), c(3, 3), c(2, 2)))
      )
    )
    expect_golden(gee_geometry(mp), "geojson_multipolygon")
    gc <- list(
      type = "GeometryCollection",
      geometries = list(
        list(type = "Point", coordinates = c(1, 2)),
        list(type = "LineString", coordinates = list(c(0, 0), c(1, 1)))
      )
    )
    expect_golden(gee_geometry(gc), "geojson_collection")
  })

  it("encodes features and feature collections", {
    expect_golden(
      gee_feature(gee_geometry_point(c(1, 2)), list(name = "a", v = 1)),
      "feature"
    )
    fc <- gee_feature_collection(list(
      gee_feature(gee_geometry_point(c(1, 2)), list(a = 1)),
      gee_feature(gee_geometry_point(c(3, 4)), list(a = 2))
    ))
    expect_golden(fc, "feature_collection_list")
  })

  it("encodes collection helpers and filters", {
    ic <- gee_image_collection("COPERNICUS/S2_SR_HARMONIZED")
    expect_golden(gee_collection_filter_date(ic, "2024-06-01", "2024-07-01"), "filter_date")
    expect_golden(gee_collection_filter_bounds(ic, gee_geometry_point(c(1, 2))), "filter_bounds")
    expect_golden(ic$filterDate("2024-06-01", "2024-07-01"), "filter_date")
    fc <- gee_feature_collection("USDOS/LSIB_SIMPLE/2017")
    expect_golden(gee_collection_filter(fc, gee_filter_eq("country_na", "Spain")), "filter_eq")
    expect_golden(gee_filter_lte("x", 5), "filter_lte")
    expect_golden(gee_filter_neq("x", "a"), "filter_neq")
    expect_golden(gee_filter_and(gee_filter_gt("a", 1), gee_filter_lt("a", 5)), "filter_and")
    expect_golden(gee_collection_first(ic), "first")
  })

  it("encodes R functions in map() and iterate()", {
    ic <- gee_image_collection("COPERNICUS/S2_SR_HARMONIZED")
    expect_golden(
      gee_collection_map(ic, function(i) gee_image_normalized_difference(i, c("B8", "B4"))),
      "map_closure"
    )
    expect_golden(ic$map(\(i) i$normalizedDifference(c("B8", "B4"))), "map_closure")
    expect_golden(gee_collection_map(ic, \(i) gee_image_select(i, "B1"), drop_nulls = TRUE), "map_drop_nulls")

    fc <- gee_feature_collection("USDOS/LSIB_SIMPLE/2017")
    # The Python client always sends `dropNulls = false` in List.map().
    nested <- fc$map(function(f) {
      f$set("n", gee_list(c(1, 2))$map(function(x) gee_number(x)$add(1), dropNulls = FALSE))
    })
    expect_golden(nested, "nested_map")

    it_result <- ic$iterate(function(i, prev) gee_list(prev)$add(i$date()), gee_list(list()))
    expect_golden(it_result, "iterate")
  })

  it("encodes generated algorithms with promotion", {
    rr <- gee_image_reduce_region(
      gee_image("A"),
      reducer = gee$Reducer$mean(),
      geometry = gee_geometry_point(c(1, 2)),
      scale = 30
    )
    expect_golden(rr, "reduce_region")
    expect_golden(
      gee_image_visualize(gee_image("A"), bands = c("B4", "B3", "B2"), min = 0, max = 3000, gamma = 1.2),
      "visualize"
    )
    expect_golden(
      gee_image_visualize(gee_image("A"), min = 0, max = 1, palette = c("ffffff", "00ff00")),
      "palette"
    )
  })

  it("encodes client-side expression(), sort() and FeatureCollection select()", {
    a <- gee_image("A")
    expect_golden(
      gee_image_expression(a, "(b('B8') - RED) / K", list(RED = gee_image_select(a, "B4"), K = 3)),
      "expression"
    )
    expect_golden(a$expression("b(0) * 2"), "expression_no_map")

    ic <- gee_image_collection("COPERNICUS/S2_SR_HARMONIZED")
    expect_golden(gee_collection_sort(ic, "CLOUDY_PIXEL_PERCENTAGE"), "sort")
    expect_golden(ic$sort("CLOUDY_PIXEL_PERCENTAGE", FALSE), "sort_descending")

    fc <- gee_feature_collection("USDOS/LSIB_SIMPLE/2017")
    expect_golden(gee_feature_collection_select(fc, c("country_na", "wld_rgn")), "fc_select")
    expect_golden(fc$select("country_na", "wld_rgn"), "fc_select_varargs")
    expect_golden(
      fc$select(list("country_na"), list("name"), retainGeometry = FALSE),
      "fc_select_new_names"
    )
    expect_golden(
      gee_feature_collection_select(fc, "country_na", new_properties = "name", retain_geometry = FALSE),
      "fc_select_new_names"
    )
  })

  it("respects the depth limit of the optimizer", {
    x <- gee_number(1)
    for (i in 0:29) x <- x$add(i)
    expect_golden(x, "deep_chain")
  })
})

describe("gee_serialize()", {
  it("returns JSON text and validates `pretty`", {
    out <- gee_serialize(gee_number(1))
    expect_s3_class(out, "json")
    expect_error(gee_serialize(gee_number(1), pretty = "yes"), "TRUE")
  })

  it("errors on objects it cannot encode", {
    expect_error(gee_serialize(list(a = 1, 2)), "fully named")
    expect_error(gee_serialize(new.env()), "Cannot encode")
  })

  it("errors on unnamed function arguments outside a function", {
    unbound <- gee_new("Image", node_variable())
    expect_error(gee_serialize(unbound), "client-side operations")
  })
})
