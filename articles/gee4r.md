# Get started with gee4r

gee4r is a native R client for Google Earth Engine. This article shows
how to connect, build Earth Engine computations, and get the results
into R as rasters, vector data and maps. The code needs Earth Engine
credentials, so it is not run when building the article.

## Connect

Earth Engine requires a Google Cloud project registered for Earth
Engine, with the Earth Engine API enabled. Log in once with the gcloud
CLI:

``` bash
gcloud auth application-default login --scopes=https://www.googleapis.com/auth/earthengine,https://www.googleapis.com/auth/cloud-platform
```

Then connect from R:

``` r

library(gee4r)
gee_initialize(project = "my-project")
gee_session()
```

[`gee_initialize()`](https://cidree.github.io/gee4r/reference/gee_initialize.md)
looks for credentials in several places (see
[`?gee_auth`](https://cidree.github.io/gee4r/reference/gee_auth.md)):
service account keys, credentials of the Earth Engine Python client,
credentials saved with your own OAuth client, and gcloud. You can also
set the project once with the environment variable
`EARTHENGINE_PROJECT`.

## Find datasets

[`gee_search_datasets()`](https://cidree.github.io/gee4r/reference/gee_search_datasets.md)
searches the Earth Engine data catalog (and, with `source = "all"`, the
community catalog) by keywords. Every term must match the dataset ID,
title, tags or provider:

``` r

gee_search_datasets(c("sentinel-2", "level-2a"))
gee_search_datasets("elevation", type = "image")
```

## Build computations

Earth Engine objects are created with constructors such as
[`gee_image()`](https://cidree.github.io/gee4r/reference/gee_image.md),
[`gee_image_collection()`](https://cidree.github.io/gee4r/reference/gee_image_collection.md),
[`gee_feature_collection()`](https://cidree.github.io/gee4r/reference/gee_feature_collection.md)
and
[`gee_geometry()`](https://cidree.github.io/gee4r/reference/gee_geometry.md),
and transformed with the functions generated from the Earth Engine
algorithms. Nothing is computed until you request a result: printing an
object only shows the expression.

``` r

dem <- gee_image("USGS/SRTMGL1_003")
slope <- gee_terrain_slope(dem)
slope
#> <gee Image>
#> Terrain.slope(input = Image.load(id = "USGS/SRTMGL1_003"))
```

Function names follow the Earth Engine algorithm names in snake_case,
prefixed with `gee_`: `Image.reduceRegion` is
[`gee_image_reduce_region()`](https://cidree.github.io/gee4r/reference/gee_image_reduce_region.md).
Use
[`gee_algorithms()`](https://cidree.github.io/gee4r/reference/gee_algorithms.md)
to search them:

``` r

gee_algorithms("^Image\\.reduce")
```

The same methods are available with `$` and the original camelCase
names, which makes it easy to port code from the JavaScript Code Editor
or the Python client:

``` r

ndvi <- gee$ImageCollection("COPERNICUS/S2_SR_HARMONIZED")$
  filterDate("2024-06-01", "2024-09-01")$
  filterBounds(gee$Geometry$Point(c(-3.7, 40.4)))$
  map(\(img) img$normalizedDifference(c("B8", "B4")))$
  median()
```

### Operators and math functions

Images and numbers work with the usual R operators (`+`, `-`, `*`, `/`,
`^`, `>`, `==`, `&`, `!`, …) and math functions
([`sqrt()`](https://rdrr.io/r/base/MathFun.html),
[`log()`](https://rdrr.io/r/base/Log.html),
[`abs()`](https://rdrr.io/r/base/MathFun.html),
[`round()`](https://rdrr.io/r/base/Round.html), …). Each one builds the
matching Earth Engine algorithm, so `nir - red` is
`gee_image_subtract(nir, red)`. See
[`?gee_operators`](https://cidree.github.io/gee4r/reference/gee_operators.md).

``` r

s2_image <- gee_image_collection("COPERNICUS/S2_SR_HARMONIZED") |>
  gee_collection_filter_date("2024-06-01", "2024-09-01") |>
  gee_collection_filter_bounds(c(-3.9, 40.3, -3.5, 40.6)) |>
  gee_image_collection_median()
nir <- gee_image_select(s2_image, "B8")
red <- gee_image_select(s2_image, "B4")

ndvi <- (nir - red) / (nir + red)
vegetation <- ndvi > 0.4 & dem < 1000
```

### Functions that run on the server

Functions passed to
[`gee_collection_map()`](https://cidree.github.io/gee4r/reference/gee_collection_map.md)
or
[`gee_collection_iterate()`](https://cidree.github.io/gee4r/reference/gee_collection_iterate.md)
are written in R but run on the Earth Engine servers. gee4r calls them
once with a placeholder argument to record the operations they apply.
Use only Earth Engine operations on their arguments:

``` r

mask_clouds <- function(img) {
  scl <- img$select("SCL")
  clear <- scl != 3 & scl != 8 & scl != 9 & scl != 10
  img$updateMask(clear)
}

s2 <- gee_image_collection("COPERNICUS/S2_SR_HARMONIZED") |>
  gee_collection_filter_date("2024-06-01", "2024-09-01") |>
  gee_collection_filter_bounds(c(-3.9, 40.3, -3.5, 40.6)) |>
  gee_collection_map(mask_clouds)
```

### Spatial data from R

sf objects, bounding boxes and terra extents are accepted wherever Earth
Engine expects a geometry:

``` r

madrid <- sf::st_bbox(c(xmin = -3.9, ymin = 40.3, xmax = -3.5, ymax = 40.6), crs = 4326)
s2 |> gee_collection_filter_bounds(madrid)
```

## Get values

[`gee_get_info()`](https://cidree.github.io/gee4r/reference/gee_get_info.md)
computes an object and returns its value, like `getInfo()` in the other
clients:

``` r

gee_get_info(dem$bandNames())
#> [1] "elevation"

dem |>
  gee_image_reduce_region(reducer = gee$Reducer$mean(), geometry = madrid, scale = 90) |>
  gee_get_info()
#> Object (1 property)
#> └─elevation: 658.1158
```

Metadata of images, collections and features are printed as a tree, and
[`gee_view_info()`](https://cidree.github.io/gee4r/reference/gee_view_info.md)
opens them in an interactive viewer:

``` r

gee_get_info(dem)
#> Image USGS/SRTMGL1_003 (1 band)
#> ├─type: "Image"
#> ├─bands: List (1 element)
#> │ └─[1]: "elevation", int ∈ [-32768, 32767], EPSG:4326, 1296001x417601 px
#> │   ├─id: "elevation"
#> │   ├─data_type: int ∈ [-32768, 32767]
#> │   ├─dimensions: [1296001, 417601]
#> │   ├─crs: "EPSG:4326"
#> │   └─crs_transform: List (6 elements): [0.0002777778, 0, -180.0001, 0, -0.…
#> ├─version: 1641990767055141
#> ├─id: "USGS/SRTMGL1_003"
#> └─properties: Object (24 properties)
#>   └─...
```

## Download rasters

[`gee_as_terra()`](https://cidree.github.io/gee4r/reference/gee_as_terra.md)
downloads the pixels of an image over a region as a `SpatRaster`. Large
areas are split into several requests that run in parallel.

``` r

ndvi_median <- s2 |>
  gee_collection_map(\(img) img$normalizedDifference(c("B8", "B4"))$rename("ndvi")) |>
  gee_image_collection_median()

r <- gee_as_terra(ndvi_median, region = madrid, scale = 20, crs = "EPSG:25830")
terra::plot(r)
```

## Download vector data

[`gee_as_sf()`](https://cidree.github.io/gee4r/reference/gee_as_sf.md)
downloads a feature collection as an sf object, and
[`gee_as_duckspatial()`](https://cidree.github.io/gee4r/reference/gee_as_duckspatial.md)
opens it with DuckDB as a lazy `duckspatial_df`:

``` r

countries <- gee_feature_collection("USDOS/LSIB_SIMPLE/2017")

spain <- countries |>
  gee_collection_filter(gee_filter_eq("country_na", "Spain")) |>
  gee_as_sf()

countries_ddbs <- gee_as_duckspatial(countries)
```

## Make maps

[`gee_map()`](https://cidree.github.io/gee4r/reference/gee_map.md)
creates a mapgl map with an Earth Engine layer, and
[`gee_add_layer()`](https://cidree.github.io/gee4r/reference/gee_add_layer.md)
adds layers to any mapgl map. See the [maps
article](https://cidree.github.io/gee4r/articles/maps.html) for more.

``` r

gee_map(dem, vis = list(min = 0, max = 2500, palette = c("darkgreen", "khaki", "brown")), name = "dem") |>
  gee_add_layer(ndvi_median, vis = list(min = 0, max = 0.8, palette = c("white", "darkgreen")), name = "ndvi") |>
  mapgl::add_layers_control()
```

`gee_map(engine = "mapbox")` creates a Mapbox map instead (it needs a
Mapbox access token in the `MAPBOX_PUBLIC_TOKEN` environment variable).
Layers can also be added to any map created with mapgl, and `fit = TRUE`
zooms to them:

``` r

mapgl::mapboxgl(style = mapgl::mapbox_style("satellite")) |>
  gee_add_layer(ndvi_median, vis = list(min = 0, max = 0.8, palette = c("white", "darkgreen")), fit = TRUE)
```
