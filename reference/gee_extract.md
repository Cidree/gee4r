# Extract image values for points and polygons

Summarizes the pixels of an image (or of every image of a collection)
inside each feature of `y`, with `Image.reduceRegions` on the Earth
Engine servers, and downloads the results as an sf object or a data
frame. It covers zonal statistics (the mean of each band in each
polygon) and time series at points or polygons.

## Usage

``` r
gee_extract(
  x,
  y,
  fun = "mean",
  scale = NULL,
  crs = NULL,
  tile_scale = NULL,
  batch_size = 500,
  geometry = TRUE,
  quiet = NULL
)
```

## Arguments

- x:

  An Earth Engine `Image` or `ImageCollection`.

- y:

  Features to extract values for: an sf object (or `sfc`, terra
  `SpatVector` or `duckspatial_df`), or an Earth Engine
  `FeatureCollection`, `Feature` or `Geometry`.

- fun:

  Reducer: the name of an Earth Engine reducer without arguments
  (`"mean"`, `"median"`, `"min"`, `"max"`, `"sum"`, `"count"`,
  `"first"`, `"mode"`, `"stdDev"`, ...) or a `Reducer` object, such as
  `gee$Reducer$percentile(c(10, 90))`. Several statistics at once: a
  character vector of names (`c("min", "mean", "max")`) or a list mixing
  names and `Reducer` objects; they are combined into one reducer
  (`Reducer.combine`), so all are computed in the same pass.

- scale:

  Pixel size in meters at which to reduce. When `NULL`, the nominal
  scale of the first band (of the first image of a collection) is used.
  Composites made on the server (e.g. with
  [`gee_image_collection_median()`](https://cidree.github.io/gee4r/reference/gee_image_collection_median.md))
  have no native scale, so set it for them.

- crs:

  Optional projection to reduce in, such as `"EPSG:3035"`.

- tile_scale:

  Optional number between 0.1 and 16 that reduces the memory used per
  tile; increase it if the computation runs out of memory.

- batch_size:

  Number of local features sent per request.

- geometry:

  Logical. Return an sf object (`TRUE`) or a data frame without
  geometries (`FALSE`)?

- quiet:

  Logical. Suppress messages?

## Value

An sf object (or a data frame when `geometry = FALSE`) with the columns
of `y` and the reducer outputs, named as Earth Engine names them: the
band names for a single-output reducer (such as `"mean"`) on a multiband
image, the output names (such as `mean`, or `p10` and `p90`) on a
single-band image, and names such as `B4_p10` otherwise. Features
outside the image or fully masked get `NA`. For an `ImageCollection`,
there is one row per feature and image, with the columns `image_id` (the
image's `system:index`) and `date` (its `system:time_start`, as a
`POSIXct` in UTC).

## Details

Local features are sent to Earth Engine in batches of `batch_size`,
without their attributes, and the results are joined back to `y`, so the
output keeps the attributes, geometry and CRS of `y`. For an Earth
Engine collection, the features are downloaded with their properties and
geometry (in longitude/latitude).

Features with no valid pixels (for example, outside the image or fully
masked) get `NA`.

## See also

Other download:
[`gee_as_duckspatial()`](https://cidree.github.io/gee4r/reference/gee_as_duckspatial.md),
[`gee_as_sf()`](https://cidree.github.io/gee4r/reference/gee_as_sf.md),
[`gee_as_terra()`](https://cidree.github.io/gee4r/reference/gee_as_terra.md),
[`gee_get_info()`](https://cidree.github.io/gee4r/reference/gee_get_info.md),
[`gee_view_info()`](https://cidree.github.io/gee4r/reference/gee_view_info.md)

## Examples

``` r
if (FALSE) { # gee_is_initialized() && rlang::is_installed("sf")
pts <- sf::st_as_sf(
  data.frame(site = c("a", "b"), lon = c(-3.70, -3.60), lat = c(40.42, 40.45)),
  coords = c("lon", "lat"), crs = 4326
)

# Elevation at points
gee_image("USGS/SRTMGL1_003") |>
  gee_extract(pts)

# Several statistics in 1 km buffers
gee_image("USGS/SRTMGL1_003") |>
  gee_extract(sf::st_buffer(pts, 1000), fun = c("min", "mean", "max"))

# NDVI time series at points
gee_image_collection("MODIS/061/MOD13Q1") |>
  gee_collection_filter_date("2024-01-01", "2024-04-01") |>
  gee_image_collection_select("NDVI") |>
  gee_extract(pts, fun = "first", scale = 250)
}
```
