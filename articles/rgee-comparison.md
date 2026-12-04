# gee4r and rgee

[rgee](https://github.com/r-spatial/rgee) has been the way to use Google
Earth Engine from R for years. gee4r covers the same ground with a
different design. This article compares the two packages and shows how
common rgee code translates to gee4r. The code needs Earth Engine
credentials, so it is not run when building the article.

If you are new to gee4r, start with [Get
started](https://cidree.github.io/gee4r/articles/gee4r.html) and the
[Introduction to
gee4r](https://cidree.github.io/gee4r/articles/introduction.html).

## Two designs

rgee is a wrapper around the official Python client (`earthengine-api`),
called from R through reticulate. Every `ee$...` call runs Python code,
and results are converted from Python to R objects.

gee4r does not use Python. It builds Earth Engine expressions as R
objects, serializes them to JSON exactly as the Python client does, and
sends them to the [Earth Engine REST
API](https://developers.google.com/earth-engine/reference/rest) with
httr2. Results are parsed directly into R objects.

Most of the differences below follow from this choice.

|  | rgee | gee4r |
|----|----|----|
| Backend | Python client through reticulate | REST API through httr2 |
| Requirements | R, Python, `earthengine-api`, numpy | R packages only |
| Algorithms | Everything the Python client exposes | ~900 functions generated from the algorithm list, [`gee_call()`](https://cidree.github.io/gee4r/reference/gee_call.md) for anything newer |
| Code style | `ee$Image(...)$method()` | `gee_image_*()` functions for the pipe, and `$` methods with the same names as rgee |
| Documentation | Python docstrings (`ee_help()`) | An R help page for every algorithm |
| Inspecting values | `$getInfo()`, `ee_print()` | [`gee_get_info()`](https://cidree.github.io/gee4r/reference/gee_get_info.md) (printed as a tree), [`gee_view_info()`](https://cidree.github.io/gee4r/reference/gee_view_info.md) |
| Rasters | `ee_as_rast()`, `ee_as_stars()` through `getDownloadURL`, Google Drive or Cloud Storage | [`gee_as_terra()`](https://cidree.github.io/gee4r/reference/gee_as_terra.md): parallel `computePixels` requests, no intermediate storage |
| Vectors | `ee_as_sf()` through `getInfo`, Google Drive or Cloud Storage | [`gee_as_sf()`](https://cidree.github.io/gee4r/reference/gee_as_sf.md) and [`gee_as_duckspatial()`](https://cidree.github.io/gee4r/reference/gee_as_duckspatial.md): paged `computeFeatures` requests |
| Maps | `Map$addLayer()` (leaflet) | [`gee_map()`](https://cidree.github.io/gee4r/reference/gee_map.md), [`gee_add_layer()`](https://cidree.github.io/gee4r/reference/gee_add_layer.md) (mapgl) |
| Thumbnails and GIFs | `$getThumbURL()`, `ee_utils_gif_creator()` | [`gee_thumbnail()`](https://cidree.github.io/gee4r/reference/gee_thumbnail.md), [`gee_thumbnail_url()`](https://cidree.github.io/gee4r/reference/gee_thumbnail_url.md), [`gee_video_thumbnail_url()`](https://cidree.github.io/gee4r/reference/gee_video_thumbnail_url.md) |
| Export tasks | `ee_image_to_drive()`, `ee_table_to_asset()`, …, `ee_monitoring()` | [`gee_export_image_to_drive()`](https://cidree.github.io/gee4r/reference/gee_export_image.md), [`gee_export_table_to_asset()`](https://cidree.github.io/gee4r/reference/gee_export_table.md), …, [`gee_task_wait()`](https://cidree.github.io/gee4r/reference/gee_task.md) |
| Asset management | `ee_manage_*()` | `gee_asset_*()` |

## Installation and authentication

rgee needs a Python environment with the Earth Engine Python client.
`ee_install()` creates one, and `ee_check()` diagnoses problems with it:

``` r

install.packages("rgee")
library(rgee)
ee_install()                     # creates a Python environment
ee_Initialize(project = "my-project")
```

Python environments are the most common source of rgee issues:
conflicting Python versions, reticulate picking the wrong environment,
or an `earthengine-api` version that does not match what rgee expects.

gee4r only needs R packages. It reuses credentials you may already have
(gcloud application default credentials, the files written by
`earthengine authenticate`, or service account keys) or your own OAuth
client (see
[`?gee_auth`](https://cidree.github.io/gee4r/reference/gee_auth.md)):

``` bash
gcloud auth application-default login --scopes=https://www.googleapis.com/auth/earthengine,https://www.googleapis.com/auth/cloud-platform
```

``` r

install.packages("gee4r")
library(gee4r)
gee_initialize(project = "my-project")
```

## Building computations

Code written for rgee (or for the JavaScript and Python clients) works
almost unchanged with gee4r: replace `ee` with `gee`. Both packages use
the same method names:

``` r

# rgee
ndvi <- ee$ImageCollection("COPERNICUS/S2_SR_HARMONIZED")$
  filterDate("2024-06-01", "2024-09-01")$
  filterBounds(ee$Geometry$Point(c(-3.7, 40.4)))$
  map(function(img) img$normalizedDifference(c("B8", "B4")))$
  median()
```

``` r

# gee4r
ndvi <- gee$ImageCollection("COPERNICUS/S2_SR_HARMONIZED")$
  filterDate("2024-06-01", "2024-09-01")$
  filterBounds(gee$Geometry$Point(c(-3.7, 40.4)))$
  map(\(img) img$normalizedDifference(c("B8", "B4")))$
  median()
```

gee4r also offers every algorithm as a regular R function, named after
the algorithm in snake_case and designed for the native pipe. These
functions have their own help pages, argument names and autocompletion:

``` r

ndvi <- gee_image_collection("COPERNICUS/S2_SR_HARMONIZED") |>
  gee_collection_filter_date("2024-06-01", "2024-09-01") |>
  gee_collection_filter_bounds(gee_geometry_point(c(-3.7, 40.4))) |>
  gee_collection_map(\(img) gee_image_normalized_difference(img, c("B8", "B4"))) |>
  gee_image_collection_median()

?gee_image_normalized_difference
```

Both styles can be mixed, and both produce the same expression.

### R functions that run on the server

Functions passed to `map()` or `iterate()` run on the Earth Engine
servers, so they must be translated into Earth Engine function
definitions. rgee passes R functions to Python through reticulate; in
some cases (for example mapping over an `ee$List`, or `iterate()`) they
need to be wrapped with `ee_utils_pyfunc()`:

``` r

# rgee
ee$List$sequence(1, 5)$map(ee_utils_pyfunc(function(x) ee$Number(x)$multiply(2)))
```

gee4r translates R functions itself, calling them once with placeholder
arguments to record the operations they apply, in the same way as the
Python client. No wrapper is needed:

``` r

# gee4r
gee$List$sequence(1, 5)$map(\(x) gee_number(x)$multiply(2))
```

### Spatial data from R

Both packages accept sf objects. In rgee, `sf_as_ee()` converts them to
Earth Engine objects (and can upload large data as assets). In gee4r, sf
objects, bounding boxes and terra extents are accepted directly wherever
a geometry is expected, and
[`gee_feature_collection()`](https://cidree.github.io/gee4r/reference/gee_feature_collection.md)
converts an sf data frame. The data travel inside the request, so this
is meant for small data:

``` r

madrid <- sf::st_bbox(c(xmin = -3.9, ymin = 40.3, xmax = -3.5, ymax = 40.6), crs = 4326)
ndvi |> gee_image_clip(madrid)
```

## Inspecting values

In rgee, `$getInfo()` returns the value converted from Python, and
`ee_print()` prints a summary of image and collection metadata:

``` r

# rgee
dem <- ee$Image("USGS/SRTMGL1_003")
dem$bandNames()$getInfo()
ee_print(dem)
```

In gee4r,
[`gee_get_info()`](https://cidree.github.io/gee4r/reference/gee_get_info.md)
(or `$getInfo()`) computes any object. Metadata come back as R lists
that print as a tree, and
[`gee_view_info()`](https://cidree.github.io/gee4r/reference/gee_view_info.md)
opens them as a collapsible tree in the Viewer:

``` r

# gee4r
dem <- gee_image("USGS/SRTMGL1_003")
dem |> gee_get_info()
#> Image USGS/SRTMGL1_003 (1 band)
#> ├─type: "Image"
#> ├─bands: List (1 element)
#> │ └─[1]: "elevation", int ∈ [-32768, 32767], EPSG:4326, 1296001x417601 px
#> │   ├─id: "elevation"
#> │   ├─data_type: int ∈ [-32768, 32767]
#> │   ├─dimensions: [1296001, 417601]
#> │   ├─crs: "EPSG:4326"
#> │   └─crs_transform: [0.0002777778, 0, -180.0001, 0, -0.0002777778, 60.00014]
#> ├─version: 1641990767055141
#> ├─id: "USGS/SRTMGL1_003"
#> └─properties: ...

gee_view_info(dem)
```

Printing an Earth Engine object in gee4r never contacts the server: it
shows the expression.

## Downloading rasters

rgee downloads images with `ee_as_rast()` (terra) or `ee_as_stars()`
(stars). With `via = "getDownloadURL"` the image must fit in a single
request (a few tens of MB). Larger images go through an export task to
Google Drive or Cloud Storage (`via = "drive"` or `via = "gcs"`), which
requires the googledrive or googleCloudStorageR packages and waits for
the task to finish:

``` r

# rgee
ee_Initialize(project = "my-project", drive = TRUE)
r <- ee_as_rast(ndvi, region = sf_as_ee(madrid)$geometry(), scale = 20, via = "drive")
```

gee4r uses the `computePixels` endpoint.
[`gee_as_terra()`](https://cidree.github.io/gee4r/reference/gee_as_terra.md)
splits the region into tiles that fit in one request, downloads them in
parallel and mosaics them into a `SpatRaster`. There are no export tasks
and nothing is written to Drive:

``` r

# gee4r
r <- gee_as_terra(ndvi, region = madrid, scale = 20, crs = "EPSG:25830")
```

For very large outputs (country-wide images at high resolution), an
export task is still the right tool. Both packages start them and
download the results. rgee uses the googledrive and googleCloudStorageR
packages; gee4r calls the Drive and Cloud Storage APIs with its own
credentials (Drive needs the Drive scope, see [Getting results out of
Earth
Engine](https://cidree.github.io/gee4r/articles/getting-results.html#downloading-exports-gee_task_download)):

``` r

# rgee
task <- ee_image_to_drive(ndvi, region = sf_as_ee(madrid)$geometry(), scale = 20, folder = "rgee")
task$start()
ee_monitoring(task)
r <- ee_drive_to_local(task, dsn = "ndvi.tif")
```

``` r

# gee4r: the task starts right away
task <- gee_export_image_to_drive(ndvi, region = madrid, scale = 20, folder = "gee4r")
files <- gee_task_download(task, path = "data")  # waits for the task
r <- terra::rast(files)
```

## Downloading vector data

rgee’s `ee_as_sf()` uses `getInfo` by default, limited to a few thousand
features, and Drive or Cloud Storage beyond that:

``` r

# rgee
countries <- ee$FeatureCollection("USDOS/LSIB_SIMPLE/2017")
spain <- ee_as_sf(countries$filter(ee$Filter$eq("country_na", "Spain")))
```

gee4r’s
[`gee_as_sf()`](https://cidree.github.io/gee4r/reference/gee_as_sf.md)
pages through the `computeFeatures` endpoint, so large collections are
downloaded without Drive.
[`gee_as_duckspatial()`](https://cidree.github.io/gee4r/reference/gee_as_duckspatial.md)
writes them to DuckDB and returns a lazy `duckspatial_df`:

``` r

# gee4r
countries <- gee_feature_collection("USDOS/LSIB_SIMPLE/2017")
spain <- countries |>
  gee_collection_filter(gee_filter_eq("country_na", "Spain")) |>
  gee_as_sf()

countries_ddbs <- gee_as_duckspatial(countries)
```

To extract image values at points or polygons (what `ee_extract()` does
in rgee), use `reduceRegions()` and download the result:

``` r

# gee4r
gee_image_reduce_regions(dem, gee_feature_collection(spain), reducer = gee$Reducer$mean(), scale = 90) |>
  gee_as_sf()
```

## Maps

rgee draws Earth Engine layers on leaflet maps with the `Map` object:

``` r

# rgee
Map$centerObject(dem)
Map$addLayer(dem, list(min = 0, max = 2500), "dem")
```

gee4r uses mapgl (MapLibre GL), which renders vector tiles and handles
large maps with many layers.
[`gee_add_layer()`](https://cidree.github.io/gee4r/reference/gee_add_layer.md)
works on any mapgl map, so Earth Engine layers can be combined with the
rest of mapgl’s features:

``` r

# gee4r
gee_map(dem, vis = list(min = 0, max = 2500), name = "dem", center = madrid) |>
  gee_add_layer(ndvi, vis = list(min = 0, max = 0.8, palette = c("white", "darkgreen")), name = "ndvi") |>
  mapgl::add_layers_control()
```

![](figures/rgee-layers.jpg)

MapLibre map of NDVI around Madrid over an elevation layer, with a
layers control button

## Which one should I use?

gee4r is a better fit if you want to avoid managing Python, download
data directly into terra, sf or DuckDB, or write Earth Engine code with
R conventions (pipes, help pages, autocompletion).

rgee is still the better choice if you depend on uploading large local
data as assets, or on the packages built on top of it, such as
rgeeExtra.

## Translation table

| rgee | gee4r |
|----|----|
| `ee_Initialize()` | [`gee_initialize()`](https://cidree.github.io/gee4r/reference/gee_initialize.md) |
| `ee$Image("id")` | `gee_image("id")` or `gee$Image("id")` |
| `ee$ImageCollection("id")` | `gee_image_collection("id")` |
| `ee$FeatureCollection("id")` | `gee_feature_collection("id")` |
| `ee$Geometry$Point(c(x, y))` | `gee_geometry_point(c(x, y))` |
| `sf_as_ee(x)` | `gee_feature_collection(x)` or `gee_geometry(x)` |
| `x$getInfo()` | `gee_get_info(x)` or `x$getInfo()` |
| `ee_print(x)` | `gee_get_info(x)`, `gee_view_info(x)` |
| `ee_help(x)` | [`?gee_image_normalized_difference`](https://cidree.github.io/gee4r/reference/gee_image_normalized_difference.md), [`gee_algorithms()`](https://cidree.github.io/gee4r/reference/gee_algorithms.md) |
| `x + y`, `x > 0`, `sqrt(x)` (operators on images and numbers) | the same: `x + y`, `x > 0`, `sqrt(x)` ([`?gee_operators`](https://cidree.github.io/gee4r/reference/gee_operators.md)) |
| `x$expression(...)` | [`gee_image_expression()`](https://cidree.github.io/gee4r/reference/gee_image_expression.md) or `x$expression(...)` |
| `x$sort(...)` | [`gee_collection_sort()`](https://cidree.github.io/gee4r/reference/gee_collection_sort.md) or `x$sort(...)` |
| `ee_utils_pyfunc(f)` | not needed |
| `ee_as_rast()`, `ee_as_stars()` | [`gee_as_terra()`](https://cidree.github.io/gee4r/reference/gee_as_terra.md) |
| `ee_as_sf()` | [`gee_as_sf()`](https://cidree.github.io/gee4r/reference/gee_as_sf.md), [`gee_as_duckspatial()`](https://cidree.github.io/gee4r/reference/gee_as_duckspatial.md) |
| `ee_extract()` | [`gee_image_reduce_regions()`](https://cidree.github.io/gee4r/reference/gee_image_reduce_regions.md) + [`gee_as_sf()`](https://cidree.github.io/gee4r/reference/gee_as_sf.md) |
| `Map$addLayer()` | [`gee_map()`](https://cidree.github.io/gee4r/reference/gee_map.md), [`gee_add_layer()`](https://cidree.github.io/gee4r/reference/gee_add_layer.md) |
| `x$getThumbURL()`, `x$getDownloadURL()` | [`gee_thumbnail_url()`](https://cidree.github.io/gee4r/reference/gee_thumbnail_url.md), [`gee_download_url()`](https://cidree.github.io/gee4r/reference/gee_download_url.md), or the same `$` methods |
| `ee_utils_gif_creator()`, `x$getVideoThumbURL()` | [`gee_video_thumbnail_url()`](https://cidree.github.io/gee4r/reference/gee_video_thumbnail_url.md) or `x$getVideoThumbURL()` |
| `ee_image_to_drive()`, `ee_image_to_gcs()`, `ee_image_to_asset()` | [`gee_export_image_to_drive()`](https://cidree.github.io/gee4r/reference/gee_export_image.md), [`gee_export_image_to_gcs()`](https://cidree.github.io/gee4r/reference/gee_export_image.md), [`gee_export_image_to_asset()`](https://cidree.github.io/gee4r/reference/gee_export_image.md) |
| `ee_table_to_drive()`, `ee_table_to_gcs()`, `ee_table_to_asset()` | [`gee_export_table_to_drive()`](https://cidree.github.io/gee4r/reference/gee_export_table.md), [`gee_export_table_to_gcs()`](https://cidree.github.io/gee4r/reference/gee_export_table.md), [`gee_export_table_to_asset()`](https://cidree.github.io/gee4r/reference/gee_export_table.md) |
| `ee_monitoring()`, `task$status()`, `task$cancel()` | [`gee_task_wait()`](https://cidree.github.io/gee4r/reference/gee_task.md), [`gee_task_status()`](https://cidree.github.io/gee4r/reference/gee_task.md), [`gee_task_cancel()`](https://cidree.github.io/gee4r/reference/gee_task.md), [`gee_task_list()`](https://cidree.github.io/gee4r/reference/gee_task.md) |
| `ee_drive_to_local()`, `ee_gcs_to_local()` | [`gee_task_download()`](https://cidree.github.io/gee4r/reference/gee_task_download.md) |
| `ee_get_date_ic()`, `ee_get_date_img()` | `gee_collection_aggregate_array("system:time_start")` + [`gee_get_info()`](https://cidree.github.io/gee4r/reference/gee_get_info.md) |
| `ee_manage_assetlist()` | [`gee_asset_list()`](https://cidree.github.io/gee4r/reference/gee_asset_list.md) |
| `ee_manage_asset_size()` | `gee_asset_list(size = TRUE)` |
| `ee_manage_create()` | [`gee_asset_create_folder()`](https://cidree.github.io/gee4r/reference/gee_asset_create_folder.md), [`gee_asset_create_collection()`](https://cidree.github.io/gee4r/reference/gee_asset_create_folder.md) |
| `ee_manage_delete()` | [`gee_asset_delete()`](https://cidree.github.io/gee4r/reference/gee_asset_delete.md) |
| `ee_manage_copy()`, `ee_manage_move()` | [`gee_asset_copy()`](https://cidree.github.io/gee4r/reference/gee_asset_copy.md), [`gee_asset_move()`](https://cidree.github.io/gee4r/reference/gee_asset_copy.md) |
| `ee_manage_set_properties()`, `ee_manage_delete_properties()` | [`gee_asset_set_properties()`](https://cidree.github.io/gee4r/reference/gee_asset_set_properties.md) (`NULL` deletes a property) |
| `ee_manage_asset_access()` | [`gee_asset_acl()`](https://cidree.github.io/gee4r/reference/gee_asset_acl.md), [`gee_asset_set_acl()`](https://cidree.github.io/gee4r/reference/gee_asset_acl.md) |
| `ee_manage_quota()` | [`gee_asset_quota()`](https://cidree.github.io/gee4r/reference/gee_asset_quota.md) |
