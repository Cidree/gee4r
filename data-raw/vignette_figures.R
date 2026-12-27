# -----------------------------------------------------------------------------
# Screenshots of the maps shown in the vignettes and articles
#
# The vignettes are not evaluated (they need Earth Engine credentials), and
# Earth Engine tile URLs expire after a few hours, so maps are shown as static
# screenshots. This script rebuilds the maps of each article and saves them:
#
# - vignettes/figures/           package vignettes (shipped in the tarball)
# - vignettes/articles/images/  pkgdown-only articles (build-ignored)
#
# Needs credentials, EARTHENGINE_PROJECT, webshot2 (with Chrome) and, for the
# Mapbox figure, MAPBOX_PUBLIC_TOKEN. Run from the package root:
#   Rscript data-raw/vignette_figures.R
# Pass figure names to regenerate only some: Rscript data-raw/vignette_figures.R maps-dem
# -----------------------------------------------------------------------------

devtools::load_all(quiet = TRUE)
gee_initialize()

only <- commandArgs(trailingOnly = TRUE)
dir_vignettes <- "vignettes/figures"
dir_articles <- "vignettes/articles/images"
dir.create(dir_vignettes, showWarnings = FALSE, recursive = TRUE)
dir.create(dir_articles, showWarnings = FALSE, recursive = TRUE)

# Save a map widget as a JPEG (much smaller than PNG for imagery). `delay` gives the tiles time to load.
snap <- function(map, dir, name, width = 900, height = 520, delay = 12) {
  if (length(only) > 0 && !name %in% only) return(invisible(NULL))
  tmp <- tempfile(fileext = ".html")
  htmlwidgets::saveWidget(map, tmp, selfcontained = FALSE)
  out <- file.path(dir, paste0(name, ".jpg"))
  webshot2::webshot(tmp, out, vwidth = width, vheight = height, delay = delay)
  cli::cli_alert_success("{.path {out}} ({format(structure(file.size(out), class = 'object_size'), units = 'auto')})")
  invisible(out)
}

# Objects shared by the articles ----------------------------------------------

madrid <- c(-3.9, 40.3, -3.5, 40.6)
madrid_bbox <- sf::st_bbox(c(xmin = -3.9, ymin = 40.3, xmax = -3.5, ymax = 40.6), crs = 4326)

dem <- gee_image("USGS/SRTMGL1_003")
land <- dem$updateMask(dem$gt(0))
hillshade <- gee_terrain_hillshade(dem)
ndvi_vis <- list(min = 0, max = 0.8, palette = c("white", "darkgreen"))

# Get started / Getting results out: summer NDVI median
ndvi_start <- gee_image_collection("COPERNICUS/S2_SR_HARMONIZED") |>
  gee_collection_filter_bounds(madrid) |>
  gee_collection_filter_date("2024-06-01", "2024-09-01") |>
  gee_collection_filter(gee_filter_lt("CLOUDY_PIXEL_PERCENTAGE", 20)) |>
  gee_collection_map(\(img) gee_image_normalized_difference(img, c("B8", "B4"))) |>
  gee_image_collection_median()

# Making maps: cloud-masked median
mask_clouds <- function(img) {
  scl <- img$select("SCL")
  img$updateMask(scl$neq(3)$And(scl$neq(8))$And(scl$neq(9))$And(scl$neq(10)))
}
s2 <- gee_image_collection("COPERNICUS/S2_SR_HARMONIZED") |>
  gee_collection_filter_bounds(madrid) |>
  gee_collection_filter_date("2024-06-01", "2024-09-01") |>
  gee_collection_map(mask_clouds) |>
  gee_image_collection_median()
ndvi_maps <- s2 |>
  gee_image_clip(madrid) |>
  gee_image_normalized_difference(c("B8", "B4"))

# vignettes/gee4r.qmd ---------------------------------------------------------

gee_map(ndvi_start, vis = ndvi_vis, center = madrid) |>
  snap(dir_vignettes, "ndvi")

# vignettes/rgee-comparison.qmd -------------------------------------------------

ndvi_rgee <- gee$ImageCollection("COPERNICUS/S2_SR_HARMONIZED")$
  filterDate("2024-06-01", "2024-09-01")$
  filterBounds(gee$Geometry$Point(c(-3.7, 40.4)))$
  map(\(img) img$normalizedDifference(c("B8", "B4")))$
  median()

gee_map(dem, vis = list(min = 0, max = 2500), name = "dem", center = madrid_bbox) |>
  gee_add_layer(ndvi_rgee, vis = ndvi_vis, name = "ndvi") |>
  mapgl::add_layers_control() |>
  snap(dir_vignettes, "rgee-layers")

# vignettes/articles/getting-results.qmd ---------------------------------------

gee_map(ndvi_start, vis = ndvi_vis, center = madrid) |>
  snap(dir_articles, "getting-results-ndvi")

# vignettes/articles/maps.qmd ---------------------------------------------------

gee_map(
  land,
  vis = list(min = 0, max = 2500, palette = c("#1a9850", "#fee08b", "#d73027", "white")),
  center = c(-10, 35.5, 4.5, 44)
) |>
  snap(dir_articles, "maps-dem")

gee_map(
  dem,
  vis = list(stretch = "percentile", palette = c("#1a9850", "#fee08b", "#d73027", "white")),
  name = "Elevation (m)",
  center = c(-4.5, 40, -3, 41),
  legend = TRUE
) |>
  snap(dir_articles, "maps-legend")

gee_map(
  gee_image("ESA/WorldCover/v200/2021"),
  vis = gee_dataset_vis("ESA/WorldCover/v200"),
  name = "Land cover",
  center = c(-4.5, 40, -3, 41),
  legend = TRUE
) |>
  snap(dir_articles, "maps-classes")

gee_image_collection("MODIS/061/MOD13Q1") |>
  gee_collection_filter_date("2024-01-01", "2024-06-01") |>
  gee_map_collection(
    vis = gee_dataset_vis("MODIS/061/MOD13Q1"),
    center = c(-10, 36, 4, 44),
    legend = TRUE
  ) |>
  snap(dir_articles, "maps-collection")

gee_map(hillshade, vis = list(min = 0, max = 255), center = c(-4.5, 40, -3, 41)) |>
  snap(dir_articles, "maps-hillshade")

gee_map(s2, vis = list(bands = c("B4", "B3", "B2"), min = 0, max = 3000, gamma = 1.2), center = madrid) |>
  snap(dir_articles, "maps-s2-rgb")

countries <- gee_feature_collection("USDOS/LSIB_SIMPLE/2017") |>
  gee_collection_filter(gee_filter_eq("wld_rgn", "Europe"))
gee_map(countries, vis = list(color = "#0a7ea4", stroke_width = 1), center = c(-25, 34, 45, 71)) |>
  snap(dir_articles, "maps-countries")

gee_map(hillshade, vis = list(min = 0, max = 255), name = "Hillshade", center = c(-4.5, 40, -3, 41)) |>
  gee_add_layer(
    land,
    vis = list(min = 500, max = 2000, palette = c("#1a9850", "#fee08b", "#d73027")),
    name = "Elevation",
    opacity = 0.5
  ) |>
  mapgl::add_layers_control(collapsible = TRUE) |>
  snap(dir_articles, "maps-layers")

picos <- c(-4.95, 43.1, -4.65, 43.3)
s2_picos <- gee_image_collection("COPERNICUS/S2_SR_HARMONIZED") |>
  gee_collection_filter_bounds(picos) |>
  gee_collection_filter_date("2024-06-01", "2024-10-01") |>
  gee_collection_map(mask_clouds) |>
  gee_image_collection_median()
gee_map(
  s2_picos,
  vis = list(bands = c("B4", "B3", "B2"), min = 0, max = 2500),
  center = picos,
  pitch = 60,
  bearing = 20
) |>
  gee_add_terrain(dem, exaggeration = 1.5) |>
  snap(dir_articles, "maps-terrain", delay = 40)

mapgl::maplibre(style = mapgl::carto_style("dark-matter")) |>
  gee_add_layer(ndvi_maps, vis = list(min = 0, max = 0.8, palette = c("black", "#7fbc41", "#4d9221")), fit = TRUE) |>
  mapgl::add_continuous_legend(
    "NDVI",
    values = c(0, 0.8),
    colors = c("black", "#7fbc41", "#4d9221")
  ) |>
  snap(dir_articles, "maps-dark-ndvi")

if (nzchar(Sys.getenv("MAPBOX_PUBLIC_TOKEN"))) {
  gee_map(
    ndvi_maps,
    vis = list(min = 0.3, max = 0.8, palette = c("#ffffcc", "#41ab5d", "#004529"), opacity = 0.7),
    engine = "mapbox",
    style = mapgl::mapbox_style("satellite"),
    center = madrid
  ) |>
    snap(dir_articles, "maps-mapbox")
} else {
  cli::cli_alert_warning("Skipping {.file maps-mapbox.jpg}: {.envvar MAPBOX_PUBLIC_TOKEN} is not set.")
}

url <- gee_tile_url(land, vis = list(min = 0, max = 2500, palette = c("#1a9850", "#fee08b", "#d73027")))
leaflet::leaflet() |>
  leaflet::addTiles() |>
  leaflet::addTiles(urlTemplate = url, attribution = "Google Earth Engine") |>
  leaflet::setView(lng = -3.7, lat = 40.4, zoom = 6) |>
  snap(dir_articles, "maps-leaflet")
