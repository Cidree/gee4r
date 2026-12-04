# Values of the `gee4r_row` properties of the features inlined in a request.
gee_rows_in <- function(x) {
  if (!is.list(x)) return(integer())
  out <- if (!is.null(names(x)) && "gee4r_row" %in% names(x)) {
    v <- x[["gee4r_row"]]
    as.integer(if (is.list(v)) v$constantValue else v)
  } else {
    integer()
  }
  c(out, unlist(lapply(x, gee_rows_in)))
}

# Names of the functions invoked in a request.
functions_in <- function(x) {
  if (!is.list(x)) return(character())
  c(x$functionName, unlist(lapply(x, functions_in)))
}

# Mock of table:computeFeatures answering with one feature per `gee4r_row`
# sent (times `images` for collections), with a `B1` value of 10 * row.
mock_extract <- function(images = NULL, skip = integer(), log = NULL) {
  function(req) {
    body <- request_json(req)
    if (!is.null(log)) log$bodies <- c(log$bodies, list(body))
    rows <- setdiff(unique(gee_rows_in(body$expression)), skip)
    feats <- list()
    for (r in rows) {
      for (img in images %||% list(NULL)) {
        props <- list(gee4r_row = r, B1 = 10 * r)
        if (!is.null(img)) {
          props$image_id <- img$id
          props$date <- img$date
          props$B1 <- props$B1 + img$add
        }
        feats[[length(feats) + 1]] <- list(type = "Feature", geometry = NULL, properties = props)
      }
    }
    httr2::response_json(body = list(type = "FeatureCollection", features = feats))
  }
}

local_points <- function(n = 3) {
  sf::st_as_sf(
    data.frame(site = letters[seq_len(n)], x = seq_len(n), y = seq_len(n)),
    coords = c("x", "y"), crs = 4326
  )
}

describe("gee_extract()", {
  skip_if_not_installed("sf")

  it("reduces an image over local features and joins back to them", {
    local_gee_session()
    log <- new.env()
    httr2::local_mocked_responses(mock_extract(log = log))
    pts <- local_points(3)
    out <- gee_extract(gee_image("I"), pts, scale = 30, quiet = TRUE)
    expect_s3_class(out, "sf")
    expect_equal(out$site, c("a", "b", "c"))
    expect_equal(out$B1, c(10, 20, 30))
    expect_false("gee4r_row" %in% names(out))
    expect_equal(sf::st_geometry(out), sf::st_geometry(pts))
    fns <- functions_in(log$bodies[[1]]$expression)
    expect_true("Image.reduceRegions" %in% fns)
    expect_true("Reducer.mean" %in% fns)
  })

  it("keeps features without results as NA rows", {
    local_gee_session()
    httr2::local_mocked_responses(mock_extract(skip = 2L))
    out <- gee_extract(gee_image("I"), local_points(3), scale = 30, quiet = TRUE)
    expect_equal(out$B1, c(10, NA, 30))
  })

  it("keeps the CRS of y", {
    local_gee_session()
    httr2::local_mocked_responses(mock_extract())
    pts <- sf::st_transform(local_points(2), 3857)
    out <- gee_extract(gee_image("I"), pts, scale = 30, quiet = TRUE)
    expect_equal(sf::st_crs(out), sf::st_crs(3857))
  })

  it("sends local features in batches", {
    local_gee_session()
    log <- new.env()
    httr2::local_mocked_responses(mock_extract(log = log))
    out <- gee_extract(gee_image("I"), local_points(5), scale = 30, batch_size = 2, quiet = TRUE)
    expect_length(log$bodies, 3)
    expect_equal(lapply(log$bodies, function(b) sort(unique(gee_rows_in(b$expression)))),
                 list(1:2, 3:4, 5L))
    expect_equal(out$B1, (1:5) * 10)
  })

  it("returns a data frame with geometry = FALSE", {
    local_gee_session()
    httr2::local_mocked_responses(mock_extract())
    out <- gee_extract(gee_image("I"), local_points(2), scale = 30, geometry = FALSE, quiet = TRUE)
    expect_false(inherits(out, "sf"))
    expect_named(out, c("site", "B1"))
  })

  it("extracts a long time series from a collection", {
    local_gee_session()
    log <- new.env()
    images <- list(
      list(id = "img2", date = 86400000, add = 2),
      list(id = "img1", date = 0, add = 1)
    )
    httr2::local_mocked_responses(mock_extract(images = images, log = log))
    out <- gee_extract(gee_image_collection("C"), local_points(2), scale = 30, quiet = TRUE)
    expect_equal(nrow(out), 4)
    expect_equal(names(sf::st_drop_geometry(out)), c("site", "image_id", "date", "B1"))
    expect_equal(out$site, c("a", "a", "b", "b"))
    expect_equal(out$image_id, c("img1", "img2", "img1", "img2"))
    expect_s3_class(out$date, "POSIXct")
    expect_equal(out$date[1:2], as.POSIXct(c(0, 86400), origin = "1970-01-01", tz = "UTC"))
    expect_equal(out$B1, c(11, 12, 21, 22))
    fns <- functions_in(log$bodies[[1]]$expression)
    expect_true(all(c("Collection.map", "Collection.flatten", "Image.reduceRegions") %in% fns))
  })

  it("accepts reducer objects", {
    local_gee_session()
    log <- new.env()
    httr2::local_mocked_responses(mock_extract(log = log))
    gee_extract(gee_image("I"), local_points(1), fun = gee$Reducer$percentile(c(10, 90)),
                scale = 30, quiet = TRUE)
    expect_true("Reducer.percentile" %in% functions_in(log$bodies[[1]]$expression))
  })

  it("combines several reducers into one", {
    local_gee_session()
    log <- new.env()
    httr2::local_mocked_responses(mock_extract(log = log))
    gee_extract(gee_image("I"), local_points(1), fun = c("mean", "max"), scale = 30, quiet = TRUE)
    expr <- log$bodies[[1]]$expression
    expect_true(all(c("Reducer.combine", "Reducer.mean", "Reducer.max") %in% functions_in(expr)))
    expect_match(jsonlite::toJSON(expr, auto_unbox = TRUE), '"sharedInputs":\\{"constantValue":true\\}')
  })

  it("combines reducer names and objects", {
    local_gee_session()
    log <- new.env()
    httr2::local_mocked_responses(mock_extract(log = log))
    gee_extract(gee_image("I"), local_points(1), fun = list("mean", gee$Reducer$percentile(c(10, 90))),
                scale = 30, quiet = TRUE)
    fns <- functions_in(log$bodies[[1]]$expression)
    expect_true(all(c("Reducer.combine", "Reducer.mean", "Reducer.percentile") %in% fns))
  })

  it("does not combine a single reducer", {
    expect_false("Reducer.combine" %in% functions_in(jsonlite::fromJSON(
      gee_serialize(extract_reducer("mean")), simplifyVector = FALSE
    )))
    expect_false("Reducer.combine" %in% functions_in(jsonlite::fromJSON(
      gee_serialize(extract_reducer(list("mean"))), simplifyVector = FALSE
    )))
  })

  it("serializes the collection extraction", {
    fc <- gee_feature_collection(sf::st_sf(gee4r_row = 1L, geometry = sf::st_sfc(sf::st_point(c(1, 2)), crs = 4326)))
    expr <- extract_expression(gee_image_collection("C"), fc, gee$Reducer$mean(), 30, NULL, NULL,
                               drop_geometry = TRUE)
    expect_snapshot(cat(gee_serialize(expr, pretty = TRUE)))
  })

  it("uses the nominal scale when scale is NULL", {
    local_gee_session()
    httr2::local_mocked_responses(function(req) {
      if (endpoint_of(req) == "value:compute") {
        expect_true("Projection.nominalScale" %in% functions_in(request_json(req)$expression))
        return(httr2::response_json(body = list(result = 30)))
      }
      mock_extract()(req)
    })
    expect_message(
      out <- gee_extract(gee_image("I"), local_points(1)),
      "scale"
    )
    expect_equal(out$B1, 10)
  })

  it("asks for a scale when the image has none", {
    local_gee_session()
    httr2::local_mocked_responses(function(req) {
      httr2::response_json(body = list(result = 111319.49))
    })
    expect_snapshot(gee_extract(gee_image("I"), local_points(1)), error = TRUE)
  })

  it("downloads Earth Engine collections with their properties", {
    local_gee_session()
    httr2::local_mocked_responses(mock_features(3))
    out <- gee_extract(gee_image("I"), gee_feature_collection("T"), scale = 30, quiet = TRUE)
    expect_s3_class(out, "sf")
    expect_equal(nrow(out), 3)
  })

  it("warns when values replace columns of y", {
    local_gee_session()
    httr2::local_mocked_responses(mock_extract())
    pts <- local_points(1)
    pts$B1 <- 0
    expect_warning(out <- gee_extract(gee_image("I"), pts, scale = 30, quiet = TRUE), "replaced")
    expect_equal(out$B1, 10)
  })

  it("checks its arguments", {
    local_gee_session()
    pts <- local_points(1)
    expect_snapshot(error = TRUE, {
      gee_extract(gee_feature_collection("T"), pts)
      gee_extract(gee_image("I"), "a")
      gee_extract(gee_image("I"), gee_number(1))
      gee_extract(gee_image("I"), pts, fun = "meen")
      gee_extract(gee_image("I"), pts, fun = "percentile")
      gee_extract(gee_image("I"), pts, fun = 1)
      gee_extract(gee_image("I"), pts, fun = character())
      gee_extract(gee_image("I"), pts, fun = c("mean", NA))
      gee_extract(gee_image("I"), pts, fun = c("mean", "meen"))
      gee_extract(gee_image("I"), pts, fun = c("mean", "mean"))
      gee_extract(gee_image("I"), pts, fun = list("mean", 1))
      gee_extract(gee_image("I"), pts, scale = -1)
      gee_extract(gee_image("I"), pts, batch_size = 0)
      gee_extract(gee_image("I"), pts, geometry = NA)
      gee_extract(gee_image("I"), sf::st_set_crs(pts, NA))
    })
  })
})
