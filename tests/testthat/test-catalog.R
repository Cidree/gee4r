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

# Mocks the metadata of a dataset; the requested URLs are kept in `$urls`.
local_dataset <- function(..., env = parent.frame()) {
  local_clean_session(env)
  seen <- new.env()
  httr2::local_mocked_responses(function(req) {
    seen$urls <- c(seen$urls, req$url)
    httr2::response_json(body = list(summaries = list(`gee:visualizations` = list(...))))
  }, env = env)
  seen
}
band_style <- function(name, ...) {
  list(display_name = name, image_visualization = list(band_vis = list(...)))
}

describe("gee_dataset_vis()", {
  it("returns the recommended style and caches it", {
    seen <- local_dataset(band_style(
      "Elevation",
      bands = list("elevation"), min = list(0), max = list(6000), gamma = list(1.6)
    ))
    vis <- gee_dataset_vis("USGS/SRTMGL1_003")
    expect_equal(vis, list(bands = "elevation", min = 0, max = 6000, gamma = 1.6))
    gee_dataset_vis("USGS/SRTMGL1_003")
    expect_length(seen$urls, 1)
    expect_match(seen$urls, "/catalog/USGS/USGS_SRTMGL1_003.json$")
  })

  it("finds datasets stored in projects", {
    seen <- local_dataset(band_style("A", bands = list("a")))
    gee_dataset_vis("projects/sat-io/open-datasets/x")
    gee_dataset_vis("projects/openet/assets/y")
    expect_match(seen$urls[1], "/catalog/sat-io/projects_sat-io_open-datasets_x.json$")
    expect_match(seen$urls[2], "/catalog/OpenET/projects_openet_assets_y.json$")
  })

  it("chooses between several styles", {
    local_dataset(band_style("A", bands = list("a")), band_style("B", bands = list("b")))
    expect_message(vis <- gee_dataset_vis("X/Y"), "Other styles")
    expect_equal(vis$bands, "a")
    expect_no_message(vis <- gee_dataset_vis("X/Y", style = "B"))
    expect_equal(vis$bands, "b")
    expect_error(gee_dataset_vis("X/Y", style = "C"), "no style")
  })

  it("keeps the range in raw values and drops the gain", {
    ndvi <- band_style("A", bands = list("NDVI"), min = list(0), max = list(8000), gain = list(1e-4))
    local_dataset(ndvi)
    expect_equal(gee_dataset_vis("MODIS/X"), list(bands = "NDVI", min = 0, max = 8000))
    local_dataset(band_style("A", bands = list("bio01"), min = list(-23), max = list(30), gain = list(0.1)))
    expect_equal(gee_dataset_vis("WORLDCLIM/V1/BIO"), list(bands = "bio01", min = -230, max = 300))
  })

  it("converts CSS colors", {
    local_dataset(band_style("A", bands = list("a"), palette = list("green", "teal", "ff0000")))
    expect_equal(gee_dataset_vis("X/Y")$palette, c("#008000", "#008080", "ff0000"))
  })

  it("returns the classes of the band", {
    cls <- function(value, color, description) list(value = value, color = color, description = description)
    long <- "Barren: at least 60% of\narea is non-vegetated barren (sand, rock, soil) or snow."
    style <- band_style("A", bands = list("a"), min = list(1), max = list(9), palette = list("red"))
    styles <- function(classes) {
      meta <- list(summaries = list(
        `eo:bands` = list(list(name = "b"), list(name = "a", `gee:classes` = classes)),
        `gee:visualizations` = list(style)
      ))
      dataset_styles(meta, "X/Y")$A
    }
    expect_equal(
      styles(list(cls(1, "green", "Trees > 2m"), cls(9, "ff0000", long))),
      list(bands = "a", classes = data.frame(
        value = c(1, 9), color = c("#008000", "ff0000"), label = c("Trees > 2m", "Barren")
      ))
    )
    # Labels that would be the same are not shortened
    same <- styles(list(cls(1, "red", long), cls(2, "blue", paste(long, "B"))))
    expect_match(same$classes$label, "at least 60% of area")
    # Without colors, or with too many classes, the style does not change
    expect_equal(styles(list(cls(1, NULL, "a")))$max, 9)
    expect_equal(styles(lapply(1:257, cls, "red", "a"))$max, 9)
  })

  it("fails without style, dataset or connection", {
    local_dataset(list(display_name = "T", table_visualization = list(color = "red")))
    expect_error(gee_dataset_vis("X/Y"), "no image style")
    httr2::local_mocked_responses(function(req) httr2::response(status_code = 404))
    expect_error(gee_dataset_vis("X/Z"), "^Dataset .* not found")
    httr2::local_mocked_responses(function(req) httr2::response(status_code = 403))
    expect_error(gee_dataset_vis("X/Z"), "Could not download")
    expect_error(gee_dataset_vis(1), "string")
  })
})
