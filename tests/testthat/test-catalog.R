official <- list(
  list(id = "USGS/SRTMGL1_003", title = "NASA SRTM Digital Elevation 30m", type = "image",
       provider = "NASA / USGS / JPL-Caltech", tags = "dem, elevation, srtm",
       start_date = "2000-02-11", end_date = "2000-02-22",
       asset_url = "https://developers.google.com/earth-engine/datasets/catalog/USGS_SRTMGL1_003"),
  list(id = "COPERNICUS/S2_SR_HARMONIZED", title = "Harmonized Sentinel-2 MSI: Surface Reflectance",
       type = "image_collection", provider = "European Union/ESA/Copernicus",
       tags = "copernicus, esa, msi, sentinel, sr", start_date = "2017-03-28", end_date = "2025-01-01",
       asset_url = "https://developers.google.com/earth-engine/datasets/catalog/COPERNICUS_S2_SR_HARMONIZED"),
  list(id = "USGS/GMTED2010", title = "GMTED2010: Global Multi-resolution Terrain Elevation Data 2010",
       type = "image", provider = "USGS", tags = "dem, elevation, topography",
       start_date = "2010-01-01", end_date = "2010-01-01",
       asset_url = "https://developers.google.com/earth-engine/datasets/catalog/USGS_GMTED2010")
)
community <- list(
  list(id = "projects/sat-io/open-datasets/canopy", title = "Global canopy height", type = "image",
       provider = "Someone", tags = "canopy, forest, elevation", docs = "https://gee-community-catalog.org/x")
)

# Mocks both catalogs and counts the requests.
local_catalog <- function(env = parent.frame(), fail = FALSE) {
  local_clean_session(env)
  withr::local_envvar(R_USER_CACHE_DIR = withr::local_tempdir(.local_envir = env), .local_envir = env)
  calls <- new.env()
  calls$n <- 0
  httr2::local_mocked_responses(function(req) {
    calls$n <- calls$n + 1
    if (fail) return(httr2::response(status_code = 500))
    body <- if (grepl("community", req$url)) community else official
    httr2::response_json(body = body)
  }, env = env)
  calls
}

describe("gee_search_datasets()", {
  it("matches every term, case-insensitively", {
    local_catalog()
    out <- gee_search_datasets("ELEVATION")
    expect_s3_class(out, "data.frame")
    expect_setequal(out$id, c("USGS/SRTMGL1_003", "USGS/GMTED2010"))
    expect_equal(gee_search_datasets(c("elevation", "srtm"))$id, "USGS/SRTMGL1_003")
    expect_equal(nrow(gee_search_datasets(c("elevation", "sentinel"))), 0)
    expect_equal(gee_search_datasets("sentinel-2")$id, "COPERNICUS/S2_SR_HARMONIZED")
  })

  it("puts ID and title matches first", {
    local_catalog()
    out <- gee_search_datasets("terrain")
    expect_equal(out$id, "USGS/GMTED2010")
    out <- gee_search_datasets("dem")
    expect_equal(out$id[1], "USGS/GMTED2010")
  })

  it("supports regular expressions and fixed strings", {
    local_catalog()
    expect_equal(gee_search_datasets("^USGS/S", regex = TRUE)$id, "USGS/SRTMGL1_003")
    expect_equal(nrow(gee_search_datasets("^USGS/S")), 0)
  })

  it("filters by type and returns the common columns", {
    local_catalog()
    out <- gee_search_datasets(type = "image_collection")
    expect_equal(out$id, "COPERNICUS/S2_SR_HARMONIZED")
    expect_named(out, c("id", "title", "type", "provider", "start_date", "end_date", "tags", "url", "source"))
    expect_s3_class(out$start_date, "Date")
  })

  it("combines the official and community catalogs", {
    local_catalog()
    out <- gee_search_datasets("canopy", source = "all")
    expect_equal(out$source, "community")
    expect_equal(out$url, "https://gee-community-catalog.org/x")
    expect_true(is.na(out$start_date))
    expect_equal(nrow(gee_search_datasets(source = "all")), 4)
  })

  it("caches the catalog and refreshes on request", {
    calls <- local_catalog()
    gee_search_datasets("dem")
    gee_search_datasets("sentinel")
    expect_equal(calls$n, 1)
    .gee_env$catalog <- NULL
    gee_search_datasets("dem")
    expect_equal(calls$n, 1)
    gee_search_datasets("dem", refresh = TRUE)
    expect_equal(calls$n, 2)
  })

  it("falls back to the cached copy when the download fails", {
    local_catalog()
    gee_search_datasets("dem")
    httr2::local_mocked_responses(function(req) httr2::response(status_code = 500))
    expect_warning(out <- gee_search_datasets("dem", refresh = TRUE), "cached copy")
    expect_equal(nrow(out), 2)
  })

  it("errors when the catalog cannot be downloaded", {
    local_catalog(fail = TRUE)
    expect_error(gee_search_datasets("dem"), "Could not download")
  })

  it("validates its inputs", {
    local_catalog()
    expect_error(gee_search_datasets(1), "character")
    expect_error(gee_search_datasets(source = "nope"), "must be one of")
    expect_error(gee_search_datasets(regex = NA), "TRUE")
  })
})
