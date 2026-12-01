# Mock of table:computeFeatures returning `n` features in pages of `page`.
mock_features <- function(n, page = 2) {
  function(req) {
    body <- request_json(req)
    start <- as.integer(body$pageToken %||% "0")
    ids <- seq_len(n)[seq_len(n) > start][seq_len(min(page, max(0, n - start)))]
    out <- list(type = "FeatureCollection", features = lapply(ids, fake_feature))
    if (length(ids) > 0 && max(ids) < n) out$nextPageToken <- as.character(max(ids))
    httr2::response_json(body = out)
  }
}

describe("gee_as_sf()", {
  skip_if_not_installed("sf")

  it("downloads all pages", {
    local_gee_session()
    httr2::local_mocked_responses(mock_features(5, page = 2))
    out <- gee_as_sf(gee_feature_collection("T"), quiet = TRUE)
    expect_s3_class(out, "sf")
    expect_equal(nrow(out), 5)
    expect_equal(sort(out$value), 1:5)
    expect_equal(sf::st_crs(out)$epsg, 4326)
  })

  it("limits the number of features", {
    local_gee_session()
    httr2::local_mocked_responses(function(req) {
      body <- request_json(req)
      fns <- vapply(body$expression$values, function(v) v$functionInvocationValue$functionName %||% "", "")
      expect_true("Collection.limit" %in% fns)
      expect_equal(body$pageSize, 10)
      mock_features(3)(req)
    })
    out <- gee_as_sf(gee_feature_collection("T"), max_features = 3, page_size = 10, quiet = TRUE)
    expect_equal(nrow(out), 3)
  })

  it("returns an empty sf object for empty collections", {
    local_gee_session()
    httr2::local_mocked_responses(mock_features(0))
    out <- gee_as_sf(gee_feature_collection("T"), quiet = TRUE)
    expect_equal(nrow(out), 0)
  })

  it("accepts features and geometries", {
    local_gee_session()
    httr2::local_mocked_responses(mock_features(1))
    expect_equal(nrow(gee_as_sf(gee_geometry_point(c(1, 2)), quiet = TRUE)), 1)
    expect_error(gee_as_sf(gee_image_collection("X")), "ImageCollection")
    expect_error(gee_as_sf(1), "feature collection")
  })
})

describe("gee_as_duckspatial()", {
  skip_if_not_installed("duckspatial")
  skip_on_cran()

  it("opens the downloaded features as a lazy table", {
    local_gee_session()
    httr2::local_mocked_responses(mock_features(4, page = 3))
    out <- gee_as_duckspatial(gee_feature_collection("T"), quiet = TRUE)
    expect_s3_class(out, "duckspatial_df")
    collected <- duckspatial::ddbs_collect(out, as = "sf")
    expect_equal(nrow(collected), 4)
    expect_equal(sf::st_crs(collected)$epsg, 4326L)
  })

  it("returns an empty table when there are no features", {
    local_gee_session()
    httr2::local_mocked_responses(mock_features(0))
    out <- gee_as_duckspatial(gee_feature_collection("T"), quiet = TRUE)
    expect_s3_class(out, "duckspatial_df")
    expect_equal(nrow(duckspatial::ddbs_collect(out, as = "sf")), 0)
  })
})
