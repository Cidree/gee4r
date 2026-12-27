# Getting results out of Earth Engine

Computations in Earth Engine run on Google’s servers. This article
covers the ways to get their results: as R values, as terra rasters, as
sf or duckspatial vector data, as map tiles, and as batch exports to
Google Drive, Cloud Storage or Earth Engine assets, which can then be
downloaded into R.

The code needs Earth Engine credentials, so it is not run when building
the article.

``` r

library(gee4r)
gee_initialize(project = "my-project")

madrid <- c(-3.9, 40.3, -3.5, 40.6) # xmin, ymin, xmax, ymax in degrees
dem <- gee_image("USGS/SRTMGL1_003")

ndvi <- gee_image_collection("COPERNICUS/S2_SR_HARMONIZED") |>
  gee_collection_filter_bounds(madrid) |>
  gee_collection_filter_date("2024-06-01", "2024-09-01") |>
  gee_collection_filter(gee_filter_lt("CLOUDY_PIXEL_PERCENTAGE", 20)) |>
  gee_collection_map(\(img) img$normalizedDifference(c("B8", "B4"))$rename("ndvi")) |>
  gee_image_collection_median()
```

## Overview

There are two kinds of routes. **Interactive** requests return the
result directly in the same R call, and suit results that Earth Engine
can compute in a few minutes. **Batch exports** run as tasks on the
servers, without a time limit, and write files to the cloud.

| Result | Function | Output | Route | Good for |
|----|----|----|----|----|
| Values and metadata | [`gee_get_info()`](https://cidree.github.io/gee4r/reference/gee_get_info.md) | R values, lists | Interactive | Numbers, statistics, band names, small tables |
| Rasters | [`gee_as_terra()`](https://cidree.github.io/gee4r/reference/gee_as_terra.md) | `SpatRaster` | Interactive (`computePixels`, in parallel chunks) | Images up to a few GB |
| Vector data | [`gee_as_sf()`](https://cidree.github.io/gee4r/reference/gee_as_sf.md), [`gee_as_duckspatial()`](https://cidree.github.io/gee4r/reference/gee_as_duckspatial.md) | sf, `duckspatial_df` | Interactive (`computeFeatures`, paged) | Up to a few hundred thousand features |
| Values at points and polygons | [`gee_extract()`](https://cidree.github.io/gee4r/reference/gee_extract.md) | sf, data frame | Interactive (`computeFeatures`, in batches) | Zonal statistics and time series |
| Map tiles | [`gee_map()`](https://cidree.github.io/gee4r/reference/gee_map.md), [`gee_add_layer()`](https://cidree.github.io/gee4r/reference/gee_add_layer.md), [`gee_tile_url()`](https://cidree.github.io/gee4r/reference/gee_tile_url.md) | Interactive map | Interactive (tiles) | Looking at any result, at any scale |
| Exports | `gee_export_image_to_*()`, `gee_export_table_to_*()` | Files in Drive or Cloud Storage, or assets | Batch task | Large or long computations |
| Exported files | [`gee_task_download()`](https://cidree.github.io/gee4r/reference/gee_task_download.md) | Local files | Download | Bringing exports into R |

## Values: `gee_get_info()`

[`gee_get_info()`](https://cidree.github.io/gee4r/reference/gee_get_info.md)
computes any Earth Engine object and returns its value, like `getInfo()`
in the JavaScript and Python clients (also available as `x$getInfo()`):

``` r

dem |> gee_image_band_names() |> gee_get_info()
#> [1] "elevation"

dem |>
  gee_image_reduce_region(reducer = gee_reducer_mean(), geometry = madrid, scale = 90) |>
  gee_get_info()
#> Object (1 property)
#> └─elevation: 658.1158
```

Numbers, strings and lists come back as R vectors. Dictionaries and the
metadata of images, collections and features come back as lists with
class `gee_info`, which print as a tree but otherwise behave as normal
lists.
[`gee_view_info()`](https://cidree.github.io/gee4r/reference/gee_view_info.md)
opens them as a collapsible tree in the Viewer, and `simplify = FALSE`
keeps JSON arrays as lists instead of converting them to vectors and
matrices.

Interactive computations are limited by Earth Engine: they time out
after a few minutes, and responses cannot be larger than a few MB. To
get the pixels of an image or many features, use the functions below.

## Rasters: `gee_as_terra()`

[`gee_as_terra()`](https://cidree.github.io/gee4r/reference/gee_as_terra.md)
downloads the pixels of an image over a region as a
[`terra::SpatRaster`](https://rspatial.github.io/terra/reference/SpatRaster-class.html):

``` r

r <- gee_as_terra(ndvi, region = madrid, scale = 20, crs = "EPSG:25830")
r
terra::plot(r)
```

The main arguments are:

- `region`: the area to download. An sf/sfc object,
  [`sf::st_bbox()`](https://r-spatial.github.io/sf/reference/st_bbox.html),
  [`terra::SpatExtent`](https://rspatial.github.io/terra/reference/SpatExtent-class.html),
  a `duckspatial_df`, `c(xmin, ymin, xmax, ymax)` in longitude/latitude,
  or an Earth Engine geometry, feature or feature collection (its
  bounding box is computed on the server). The result covers the
  bounding box of the region; mask it afterwards with
  [`terra::mask()`](https://rspatial.github.io/terra/reference/mask.html)
  if you need the exact shape.
- `scale` or `resolution`: the pixel size, in meters (`scale`, as in
  Earth Engine) or in units of `crs` (`resolution`).
- `crs`: the coordinate reference system of the output,
  e.g. `"EPSG:25830"`. It defaults to the CRS of `region`, or EPSG:4326.
  Earth Engine reprojects the image on the server.
- `bands`: the bands to download (all of them by default).
- `na_value`: a value to write in masked pixels, which are then read as
  `NA`.
- `file`: a path to write the result to (any format supported by
  [`terra::writeRaster()`](https://rspatial.github.io/terra/reference/writeRaster.html)).
  By default, the raster stays in temporary files.

Earth Engine limits each `computePixels` request to 48 MB and 32,768
pixels per side.
[`gee_as_terra()`](https://cidree.github.io/gee4r/reference/gee_as_terra.md)
splits larger areas into chunks that fit these limits, downloads them in
parallel (`max_active` requests at a time, 4 by default, see
`options(gee4r.max_active)`) and mosaics them into one raster:

``` r

r <- gee_as_terra(
  ndvi,
  region = sf::read_sf("study_area.gpkg"),
  scale = 10,
  crs = "EPSG:25830",
  file = "ndvi_2024.tif"
)
```

From an `ImageCollection`,
[`gee_as_terra()`](https://cidree.github.io/gee4r/reference/gee_as_terra.md)
returns a raster time series: one layer per image and band, named
`<image id>_<band>`, with the dates of the images in
[`terra::time()`](https://rspatial.github.io/terra/reference/time.html).
Filter the collection by area and dates first, since each image takes at
least one request:

``` r

ndvi_series <- gee_image_collection("COPERNICUS/S2_SR_HARMONIZED") |>
  gee_collection_filter_bounds(madrid) |>
  gee_collection_filter_date("2024-07-01", "2024-07-15") |>
  gee_collection_map(\(img) {
    img$normalizedDifference(c("B8", "B4"))$
      rename("ndvi")$
      copyProperties(img, list("system:time_start"))
  }) |>
  gee_as_terra(region = madrid, scale = 20)

terra::time(ndvi_series)
```

`normalizedDifference()` returns a new image without the date of the
original one, so `copyProperties()` is needed to keep it.

## Vector data: `gee_as_sf()` and `gee_as_duckspatial()`

[`gee_as_sf()`](https://cidree.github.io/gee4r/reference/gee_as_sf.md)
downloads a `FeatureCollection` (or a `Feature` or `Geometry`) as an sf
object in longitude/latitude (EPSG:4326). Features are requested page by
page through the `computeFeatures` endpoint (`page_size`, at most 1000
per request), so large collections do not hit the size limits of
[`gee_get_info()`](https://cidree.github.io/gee4r/reference/gee_get_info.md):

``` r

spain <- gee_feature_collection("USDOS/LSIB_SIMPLE/2017") |>
  gee_collection_filter(gee_filter_eq("country_na", "Spain")) |>
  gee_as_sf()

# Only the first 500 features
some_points <- gee_feature_collection("WRI/GPPD/power_plants") |>
  gee_as_sf(max_features = 500)
```

[`gee_as_duckspatial()`](https://cidree.github.io/gee4r/reference/gee_as_duckspatial.md)
downloads the same way, then opens the data with
[duckspatial](https://cidree.github.io/duckspatial/) as a lazy
`duckspatial_df`. The features are stored in DuckDB instead of R’s
memory, which suits large tables and fast spatial operations:

``` r

plants <- gee_feature_collection("WRI/GPPD/power_plants") |>
  gee_as_duckspatial()
```

Downloads through the interactive API suit up to a few hundred thousand
simple features. Larger tables should be exported (see below).

### Image values at points and polygons

[`gee_extract()`](https://cidree.github.io/gee4r/reference/gee_extract.md)
extracts image values at your own locations (zonal statistics). It
summarizes the pixels inside each feature with `Image.reduceRegions` on
the servers and joins the results back to your sf object, which keeps
its attributes, geometry and CRS. With several bands, each band becomes
a column; with a single band, the column is named after the statistic
(`mean`):

``` r

plots <- sf::read_sf("plots.gpkg")

plot_ndvi <- gee_extract(ndvi, plots, fun = "mean", scale = 10)
```

`fun` takes a reducer name (`"mean"`, `"median"`, `"max"`, `"count"`, …)
or a `Reducer` object, such as `gee$Reducer$percentile(c(10, 90))`,
which gives one column per band and percentile. Several statistics at
once go in a vector (or a list mixing names and `Reducer`s); they are
computed in the same pass and named after the statistic (`min`, `mean`,
`max`) on a single-band image, or `<band>_<statistic>` (`B4_mean`,
`B8_mean`, …) on a multiband one:

``` r

plot_stats <- gee_extract(ndvi, plots, fun = c("min", "mean", "max"), scale = 10)
```

When `scale` is not set, the native scale of the first band is used; set
it for composites, which have none.

From an `ImageCollection`,
[`gee_extract()`](https://cidree.github.io/gee4r/reference/gee_extract.md)
returns a time series: one row per feature and image, with the image’s
`image_id` and `date`:

``` r

ndvi_series <- gee_image_collection("COPERNICUS/S2_SR_HARMONIZED") |>
  gee_collection_filter_bounds(plots) |>
  gee_collection_filter_date("2024-01-01", "2025-01-01") |>
  gee_collection_map(\(img) {
    # addBands() keeps the properties of img, such as its date
    gee_image_add_bands(img, img$normalizedDifference(c("B8", "B4"))$rename("ndvi"))
  }) |>
  gee_image_collection_select("ndvi") |>
  gee_extract(plots, scale = 10, geometry = FALSE)
```

Rows for features outside an image’s footprint (common with tiled
collections such as Sentinel-2) or under masked pixels have `NA` values.

Local features are sent in batches of `batch_size` (500 by default). For
features already in Earth Engine (a `FeatureCollection` asset), the
results are downloaded with all their properties.

To get a sample of pixels (e.g. training data for a model),
[`gee_image_sample()`](https://cidree.github.io/gee4r/reference/gee_image_sample.md)
returns them as features:

``` r

samples <- ndvi |>
  gee_image_add_bands(dem) |>
  gee_image_sample(region = gee_geometry(madrid), scale = 30, num_pixels = 1000, geometries = TRUE) |>
  gee_as_sf()
```

## Map tiles

Maps are a result too: Earth Engine renders tiles on its servers for the
area and zoom level you are looking at, so any computation can be
explored at any scale without downloading it.
[`gee_map()`](https://cidree.github.io/gee4r/reference/gee_map.md) and
[`gee_add_layer()`](https://cidree.github.io/gee4r/reference/gee_add_layer.md)
draw them on mapgl maps (see [Making
maps](https://cidree.github.io/gee4r/articles/maps.html)):

``` r

gee_map(ndvi, vis = list(min = 0, max = 0.8, palette = c("white", "darkgreen")), center = madrid)
```

![](images/getting-results-ndvi.jpg)

Map of the summer 2024 median NDVI around Madrid

[`gee_tile_url()`](https://cidree.github.io/gee4r/reference/gee_tile_url.md)
returns the XYZ tile URL template, to use with other web map libraries
such as leaflet:

``` r

url <- gee_tile_url(ndvi, vis = list(min = 0, max = 0.8, palette = c("white", "darkgreen")))

leaflet::leaflet() |>
  leaflet::addTiles() |>
  leaflet::addTiles(urlTemplate = url)
```

Tile URLs are temporary: create a new one if a saved URL stops working.

## Thumbnails, animations and download URLs

For a quick look without a map,
[`gee_thumbnail()`](https://cidree.github.io/gee4r/reference/gee_thumbnail.md)
renders an image as a PNG on the servers, downloads it and plots it:

``` r

gee_thumbnail(ndvi, vis = list(min = 0, max = 0.8, palette = c("white", "darkgreen")), region = madrid, dimensions = 800)
```

[`gee_thumbnail_url()`](https://cidree.github.io/gee4r/reference/gee_thumbnail_url.md)
returns the URL instead (`$getThumbURL()` in the JavaScript and Python
clients).
[`gee_video_thumbnail_url()`](https://cidree.github.io/gee4r/reference/gee_video_thumbnail_url.md)
turns an image collection into an animated GIF, with one frame per
image, and
[`gee_filmstrip_thumbnail_url()`](https://cidree.github.io/gee4r/reference/gee_video_thumbnail_url.md)
stacks the frames in one image:

``` r

frames <- gee_image_collection("COPERNICUS/S2_SR_HARMONIZED") |>
  gee_collection_filter_bounds(madrid) |>
  gee_collection_filter_date("2024-01-01", "2025-01-01") |>
  gee_collection_filter(gee_filter_lt("CLOUDY_PIXEL_PERCENTAGE", 5)) |>
  gee_collection_limit(24)

gee_video_thumbnail_url(
  frames,
  vis = list(bands = c("B4", "B3", "B2"), min = 0, max = 3000),
  region = madrid,
  dimensions = 600,
  frames_per_second = 3
)
```

[`gee_download_url()`](https://cidree.github.io/gee4r/reference/gee_download_url.md)
returns a URL to download a small image as GeoTIFF (zipped by default)
or a feature collection as CSV, GeoJSON, KML or KMZ
(`$getDownloadURL()`):

``` r

url <- gee_download_url(dem, region = madrid, scale = 90, format = "geotiff")
download.file(url, "dem.tif", mode = "wb")
```

These URLs can be opened without credentials, but Earth Engine limits
them to 32 MB. Use
[`gee_as_terra()`](https://cidree.github.io/gee4r/reference/gee_as_terra.md)
or
[`gee_as_sf()`](https://cidree.github.io/gee4r/reference/gee_as_sf.md)
for larger data.

## Export tasks

For outputs too large or too slow for interactive requests (country-wide
images at high resolution, millions of features, long time series),
Earth Engine runs **batch tasks**. A task is computed on the servers
without the time limit of interactive requests, and writes its result to
one of three destinations:

| Destination | Images | Tables | Notes |
|----|----|----|----|
| Google Drive | [`gee_export_image_to_drive()`](https://cidree.github.io/gee4r/reference/gee_export_image.md) | [`gee_export_table_to_drive()`](https://cidree.github.io/gee4r/reference/gee_export_table.md) | Easy to use; Drive space of your account; downloading needs the Drive scope |
| Cloud Storage | [`gee_export_image_to_gcs()`](https://cidree.github.io/gee4r/reference/gee_export_image.md) | [`gee_export_table_to_gcs()`](https://cidree.github.io/gee4r/reference/gee_export_table.md) | Needs a bucket; downloading uses your Earth Engine credentials |
| Earth Engine asset | [`gee_export_image_to_asset()`](https://cidree.github.io/gee4r/reference/gee_export_image.md) | [`gee_export_table_to_asset()`](https://cidree.github.io/gee4r/reference/gee_export_table.md) | Keeps the result in Earth Engine, to use it in later computations |

These functions send the same requests as `Export.image.toDrive()` and
the other export functions of the JavaScript and Python clients. The
task starts right away, and the function returns a `gee_task` object.

### Exporting images

``` r

task <- gee_export_image_to_drive(
  ndvi,
  description = "ndvi_madrid_2024",
  folder = "gee4r",
  region = madrid,
  scale = 10,
  crs = "EPSG:25830",
  max_pixels = 1e10
)
task
#> <gee_task> ndvi_madrid_2024
#>   id:      ABCDEFGHIJKLMNOPQRSTUVWX
#>   type:    EXPORT_IMAGE
#>   state:   READY
```

The main arguments are:

- `description`: the name of the task, and the default file name
  (`prefix`).
- `region`, `scale`, `crs`: the area, pixel size in meters and CRS of
  the output. `region` accepts the same R spatial objects as elsewhere.
  By default, the footprint, native resolution and CRS of the image.
- `max_pixels`: Earth Engine stops exports above 1e8 pixels by default;
  raise it for large outputs.
- `file_format`: `"GeoTIFF"` (default) or `"TFRecord"`;
  `cloud_optimized = TRUE` writes Cloud Optimized GeoTIFFs.
- `folder` (Drive) or `bucket` (Cloud Storage), and `prefix`, the file
  name.

Large images are split by Earth Engine into several GeoTIFF files
(`file_dimensions` controls their size).

To Cloud Storage or to an asset:

``` r

gee_export_image_to_gcs(ndvi, bucket = "my-bucket", description = "ndvi_madrid_2024",
                        region = madrid, scale = 10, crs = "EPSG:25830")

gee_export_image_to_asset(ndvi, asset_id = "exports/ndvi_madrid_2024",
                          region = madrid, scale = 10)
```

From an `ImageCollection`, the same functions start one task per image
and return a list of tasks. The image id is added to the description and
the file name. For assets, `asset_id` is an existing image collection:

``` r

s2 <- gee_image_collection("COPERNICUS/S2_SR_HARMONIZED") |>
  gee_collection_filter_bounds(madrid) |>
  gee_collection_filter_date("2024-07-01", "2024-07-15") |>
  gee_image_collection_select(c("B4", "B8"))

tasks <- gee_export_image_to_drive(s2, description = "s2_madrid", folder = "gee4r",
                                   region = madrid, scale = 10)
lapply(tasks, gee_task_wait)

gee_asset_create_collection("exports/s2_madrid", parents = TRUE)
gee_export_image_to_asset(s2, asset_id = "exports/s2_madrid", region = madrid, scale = 10)
```

### Exporting tables

`gee_export_table_*()` write feature collections as CSV (default),
GeoJSON, KML, KMZ, Shapefile or TFRecord files, or as table assets.
`selectors` chooses the columns:

``` r

countries <- gee_feature_collection("USDOS/LSIB_SIMPLE/2017") |>
  gee_collection_filter(gee_filter_eq("wld_rgn", "Europe"))

task_table <- gee_export_table_to_drive(
  countries,
  description = "europe",
  folder = "gee4r",
  file_format = "GeoJSON",
  selectors = c("country_na", "country_co")
)
```

### Following tasks

Tasks wait in a queue and then run; large exports can take from minutes
to hours. You can follow them from R or in the *Tasks* tab of the [Code
Editor](https://code.earthengine.google.com):

``` r

gee_task_status(task)      # current state: READY, RUNNING, COMPLETED, FAILED, ...
gee_task_wait(task)        # wait until it finishes (with a progress message)
gee_task_list(n = 10)      # your recent tasks, as a data frame
gee_task_list(state = "RUNNING")
gee_task_cancel(task)
```

The task functions also accept a task ID, so you can check a task
started in another session. Once completed,
[`gee_task_status()`](https://cidree.github.io/gee4r/reference/gee_task.md)
gives the links to the outputs (`destination_uris`) and the compute used
(`eecu_seconds`).

### Using exported assets

Assets exported with
[`gee_export_image_to_asset()`](https://cidree.github.io/gee4r/reference/gee_export_image.md)
and
[`gee_export_table_to_asset()`](https://cidree.github.io/gee4r/reference/gee_export_table.md)
are regular Earth Engine data. Use them in later computations with their
full ID, without recomputing them:

``` r

ndvi_2024 <- gee_image("projects/my-project/assets/exports/ndvi_madrid_2024")
```

Exporting an intermediate result as an asset is a good way to split long
computations that time out in interactive requests.

### Managing assets

The `gee_asset_*()` functions organize the assets of your project. Ids
can be relative to the assets of the current project
(`"exports/ndvi_madrid_2024"`) or full names:

``` r

gee_asset_list("exports", recursive = TRUE, size = TRUE)   # data frame: id, type, dates, size
gee_asset_info("exports/ndvi_madrid_2024")                 # metadata, printed as a tree

gee_asset_create_folder("archive/2024", parents = TRUE)
gee_asset_move("exports/ndvi_madrid_2024", "archive/2024/ndvi_madrid")
gee_asset_set_properties("archive/2024/ndvi_madrid", list(sensor = "Sentinel-2"),
                         start_time = "2024-06-01", end_time = "2024-09-01")
gee_asset_set_acl("archive/2024/ndvi_madrid", readers = "colleague@example.com")

gee_asset_quota()                                         # assets and bytes used
gee_asset_delete("exports", recursive = TRUE)
```

## Downloading exports: `gee_task_download()`

[`gee_task_download()`](https://cidree.github.io/gee4r/reference/gee_task_download.md)
downloads the files that a completed export wrote to Google Drive or
Cloud Storage. It waits for the task to finish first (unless
`wait = FALSE`), finds all the files of the export (large images are
split into several GeoTIFF tiles), and returns their local paths:

``` r

files <- gee_task_download(task, path = "data")
files
#> [1] "data/ndvi_madrid_2024.tif"

r <- terra::rast(files)
```

When an image was split into several tiles, combine them with
[`terra::vrt()`](https://rspatial.github.io/terra/reference/vrt.html),
which mosaics them without copying the data:

``` r

r <- terra::vrt(files)
```

Tables are read with sf (or duckspatial):

``` r

europe <- gee_task_download(task_table, path = "data") |> sf::read_sf()
```

### Credentials for Cloud Storage and Drive

**Cloud Storage** downloads use the same credentials as Earth Engine
(the `cloud-platform` scope), so nothing else is needed. The bucket must
be in a project your account can read.

**Google Drive** downloads need the Drive scope
(`https://www.googleapis.com/auth/drive.readonly`), which gee4r does not
request by default, and the Google Drive API enabled in your Cloud
project. Google does not allow the gcloud CLI to request Drive scopes
(“This app is blocked”), so log in with an OAuth client of your own:

1.  In the Google Cloud console of your project, enable the [Google
    Drive
    API](https://console.cloud.google.com/apis/library/drive.googleapis.com).
2.  In *Google Auth Platform*, set up the consent screen (audience
    “External”, publishing status “Testing”) and add your Google account
    as a test user.
3.  Create a client of type “Desktop app” and download its JSON file.
4.  Log in once from R:

``` r

gee_auth(client = "client_secret.json", scopes = gee_scopes(drive = TRUE))
```

The credentials are saved and used by
[`gee_initialize()`](https://cidree.github.io/gee4r/reference/gee_initialize.md)
in later sessions. Google warns that the app is not verified: it is your
own client, so you can continue. While the client is in “Testing”,
Google expires its logins after 7 days; log in again when that happens.

## Choosing a route

- A number, a statistic, a list of dates or band names:
  **[`gee_get_info()`](https://cidree.github.io/gee4r/reference/gee_get_info.md)**.
- Looking at a result:
  **[`gee_map()`](https://cidree.github.io/gee4r/reference/gee_map.md)**,
  where nothing is downloaded, or
  **[`gee_thumbnail()`](https://cidree.github.io/gee4r/reference/gee_thumbnail.md)**
  for a static picture and
  **[`gee_video_thumbnail_url()`](https://cidree.github.io/gee4r/reference/gee_video_thumbnail_url.md)**
  for an animation.
- An image for an area you could hold in memory or on disk (up to a few
  GB):
  **[`gee_as_terra()`](https://cidree.github.io/gee4r/reference/gee_as_terra.md)**.
- Features:
  **[`gee_as_sf()`](https://cidree.github.io/gee4r/reference/gee_as_sf.md)**,
  or
  **[`gee_as_duckspatial()`](https://cidree.github.io/gee4r/reference/gee_as_duckspatial.md)**
  for large tables.
- Image values at your own points or polygons, or time series there:
  **[`gee_extract()`](https://cidree.github.io/gee4r/reference/gee_extract.md)**.
- A computation that times out, a very large area at high resolution, or
  millions of features: an **export** to Cloud Storage or Drive, then
  **[`gee_task_download()`](https://cidree.github.io/gee4r/reference/gee_task_download.md)**.
- An intermediate result you will reuse in Earth Engine: an **export to
  an asset**.
