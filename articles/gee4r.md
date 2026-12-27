# Get started with gee4r

gee4r is a native R client for [Google Earth
Engine](https://earthengine.google.com). This article explains what the
package does, how to set up a Google account and credentials to use it,
and how its functions are organized, with a few short examples. The code
needs Earth Engine credentials, so it is not run when building the
article.

## What gee4r is for

Google Earth Engine is a planetary-scale platform for geospatial
analysis. It hosts petabytes of satellite imagery and geospatial
datasets (Landsat, Sentinel, MODIS, elevation models, climate data, land
cover, administrative boundaries, …) and runs the computations on
Google’s servers. You describe what you want to compute, and Earth
Engine computes it close to the data and sends back only the result.

gee4r lets you use Earth Engine from R. It talks directly to the [Earth
Engine REST
API](https://developers.google.com/earth-engine/reference/rest), so it
does not need Python, and it connects Earth Engine with R’s spatial
packages. A typical workflow has four steps:

| Step | What you do | Main functions |
|----|----|----|
| Connect | Log in and choose your Google Cloud project | [`gee_initialize()`](https://cidree.github.io/gee4r/reference/gee_initialize.md) |
| Find data | Search the Earth Engine data catalog | [`gee_search_datasets()`](https://cidree.github.io/gee4r/reference/gee_search_datasets.md) |
| Process | Filter collections, compute indices, reduce over time or space, classify, … (on Google’s servers) | [`gee_image()`](https://cidree.github.io/gee4r/reference/gee_image.md), [`gee_image_collection()`](https://cidree.github.io/gee4r/reference/gee_image_collection.md), and ~900 functions such as [`gee_image_normalized_difference()`](https://cidree.github.io/gee4r/reference/gee_image_normalized_difference.md) |
| Get results | Look at values, draw maps, download to R, or export large outputs | [`gee_get_info()`](https://cidree.github.io/gee4r/reference/gee_get_info.md), [`gee_map()`](https://cidree.github.io/gee4r/reference/gee_map.md), [`gee_as_terra()`](https://cidree.github.io/gee4r/reference/gee_as_terra.md), [`gee_as_sf()`](https://cidree.github.io/gee4r/reference/gee_as_sf.md), [`gee_as_duckspatial()`](https://cidree.github.io/gee4r/reference/gee_as_duckspatial.md), [`gee_export_image_to_drive()`](https://cidree.github.io/gee4r/reference/gee_export_image.md), … |

Earth Engine objects in gee4r are **lazy**: building them does not
contact the server. Each function adds a step to a recipe, and the whole
recipe is sent to Earth Engine only when you ask for a result (a value,
a map, a download or an export).

## Setting up

### 1. Install the package

Install gee4r from GitHub:

``` r

# install.packages("pak")
pak::pak("Cidree/gee4r")
```

The packages for each kind of output are optional. Install the ones you
need:

``` r

install.packages(c(
  "terra",      # rasters: gee_as_terra()
  "sf",         # vector data: gee_as_sf() and spatial inputs
  "duckspatial",# vector data in DuckDB: gee_as_duckspatial()
  "mapgl",      # interactive maps: gee_map()
  "listviewer"  # interactive metadata viewer: gee_view_info()
))
```

### 2. Create a Google Cloud project registered for Earth Engine

Earth Engine requests are made on behalf of a Google Cloud project. You
need it once:

1.  **A Google account.** Any Gmail or Google Workspace account works.
2.  **A Google Cloud project.** Go to the [Google Cloud
    console](https://console.cloud.google.com/projectcreate) and create
    a project. Note its **project ID** (e.g. `my-ee-project`), which is
    not always the same as its name. Creating a project does not require
    a billing account for noncommercial use.
3.  **Register the project for Earth Engine.** Go to
    <https://code.earthengine.google.com/register>, choose the project
    and the type of use. Noncommercial use (research, education,
    nonprofits) is free; commercial use requires a paid plan. See the
    [Earth Engine access
    page](https://earthengine.google.com/noncommercial/) for details.
4.  **Enable the Earth Engine API** in the project: open the [Earth
    Engine API
    page](https://console.cloud.google.com/apis/library/earthengine.googleapis.com)
    in the Cloud console, check that your project is selected and click
    *Enable*. The registration in step 3 usually does it for you.

You can check that everything works by opening the [Earth Engine Code
Editor](https://code.earthengine.google.com) with the same account and
project.

### 3. Get credentials

gee4r needs credentials to make requests in your name. It never ships
its own login client: it uses credentials created with Google’s tools or
with an OAuth client of your own.

The simplest way on your own computer is the [gcloud
CLI](https://cloud.google.com/sdk/docs/install). Install it, then run
this once in a terminal:

``` bash
gcloud auth application-default login --scopes=https://www.googleapis.com/auth/earthengine,https://www.googleapis.com/auth/cloud-platform
```

A browser window opens to log in with your Google account. The
credentials are saved on your computer (as “application default
credentials”) and gee4r finds them in later sessions.

Other ways to log in (see
[`?gee_auth`](https://cidree.github.io/gee4r/reference/gee_auth.md)):

- **Credentials of the Earth Engine Python client.** If you already ran
  `earthengine authenticate` (in `gcloud` or `notebook` mode), gee4r
  reuses them.
- **Your own OAuth client.** Without gcloud, create an OAuth client of
  type “Desktop app” in your Cloud project, download its JSON file and
  log in once with `gee_auth(client = "client_secret.json")`. This is
  also how you get the Google Drive scope, which is needed to download
  exports from Drive (see the [Getting results out of Earth
  Engine](https://cidree.github.io/gee4r/articles/getting-results.html)
  article).
- **Service account keys**, for servers, scheduled scripts and CI:
  `gee_auth(credentials = "key.json")`, or set the environment variable
  `GOOGLE_APPLICATION_CREDENTIALS` to the key file. The service account
  must be registered for Earth Engine in your project.

### 4. Connect from R

``` r

library(gee4r)
gee_initialize(project = "my-ee-project")
#> ✔ Connected to Earth Engine with project "my-ee-project" (authorized_user
#>   credentials from ~/.config/gcloud/application_default_credentials.json).
```

[`gee_initialize()`](https://cidree.github.io/gee4r/reference/gee_initialize.md)
finds your credentials, sets the project used for all requests and
checks the connection. To avoid typing the project in every script, set
it once in your `.Renviron` file (open it with
`usethis::edit_r_environ()`):

``` bash
EARTHENGINE_PROJECT=my-ee-project
```

and then call
[`gee_initialize()`](https://cidree.github.io/gee4r/reference/gee_initialize.md)
without arguments.
[`gee_session()`](https://cidree.github.io/gee4r/reference/gee_session.md)
shows the current connection:

``` r

gee_session()
#> Earth Engine session
#> • Initialized: TRUE
#> • Project: my-ee-project
#> • Credentials: authorized_user (~/.config/gcloud/application_default_credentials.json)
```

### Troubleshooting

- **“No Google Cloud project found”**: give `project` or set
  `EARTHENGINE_PROJECT`.
- **“Could not connect to Earth Engine with project …”**: check that the
  project ID (not its name) is right, that it is registered for Earth
  Engine and that the Earth Engine API is enabled. The error message
  includes the answer of the server.
- **Permission or scope errors**: log in again with the `gcloud` command
  above, including both scopes.
- To start over in a session, use
  [`gee_deauth()`](https://cidree.github.io/gee4r/reference/gee_deauth.md)
  and then
  [`gee_initialize()`](https://cidree.github.io/gee4r/reference/gee_initialize.md)
  again.

## First steps

### How functions are named

All functions start with `gee_`. They fall into a few families:

| Family | Examples | Purpose |
|----|----|----|
| Setup | [`gee_initialize()`](https://cidree.github.io/gee4r/reference/gee_initialize.md), [`gee_auth()`](https://cidree.github.io/gee4r/reference/gee_auth.md), [`gee_session()`](https://cidree.github.io/gee4r/reference/gee_session.md) | Connect to Earth Engine |
| Constructors | [`gee_image()`](https://cidree.github.io/gee4r/reference/gee_image.md), [`gee_image_collection()`](https://cidree.github.io/gee4r/reference/gee_image_collection.md), [`gee_feature_collection()`](https://cidree.github.io/gee4r/reference/gee_feature_collection.md), [`gee_geometry()`](https://cidree.github.io/gee4r/reference/gee_geometry.md), [`gee_number()`](https://cidree.github.io/gee4r/reference/gee_primitives.md) | Create Earth Engine objects from asset IDs or R values |
| Algorithms | `gee_image_*()`, `gee_image_collection_*()`, `gee_collection_*()`, `gee_reducer_*()`, `gee_filter_*()`, … | Process data on the servers |
| Results | [`gee_get_info()`](https://cidree.github.io/gee4r/reference/gee_get_info.md), [`gee_as_terra()`](https://cidree.github.io/gee4r/reference/gee_as_terra.md), [`gee_as_sf()`](https://cidree.github.io/gee4r/reference/gee_as_sf.md), [`gee_as_duckspatial()`](https://cidree.github.io/gee4r/reference/gee_as_duckspatial.md) | Bring results into R |
| Maps | [`gee_map()`](https://cidree.github.io/gee4r/reference/gee_map.md), [`gee_map_collection()`](https://cidree.github.io/gee4r/reference/gee_map_collection.md), [`gee_add_layer()`](https://cidree.github.io/gee4r/reference/gee_add_layer.md), [`gee_add_terrain()`](https://cidree.github.io/gee4r/reference/gee_add_terrain.md) | Interactive maps |
| Exports | [`gee_export_image_to_drive()`](https://cidree.github.io/gee4r/reference/gee_export_image.md), …, [`gee_task_wait()`](https://cidree.github.io/gee4r/reference/gee_task.md), [`gee_task_download()`](https://cidree.github.io/gee4r/reference/gee_task_download.md) | Large outputs as batch tasks |

The algorithm functions are generated from the list of Earth Engine
algorithms, and named after them in snake_case:
`Image.normalizedDifference` is
[`gee_image_normalized_difference()`](https://cidree.github.io/gee4r/reference/gee_image_normalized_difference.md),
`ImageCollection.median` is
[`gee_image_collection_median()`](https://cidree.github.io/gee4r/reference/gee_image_collection_median.md),
and `Reducer.mean` is
[`gee_reducer_mean()`](https://cidree.github.io/gee4r/reference/gee_reducer_mean.md).
Their first argument is the object they work on, so they chain with the
native pipe `|>`. Every one has a help page, and
[`gee_algorithms()`](https://cidree.github.io/gee4r/reference/gee_algorithms.md)
searches them:

``` r

gee_algorithms("normalizedDifference")
#>                         name              returns
#> 1 Image.normalizedDifference Image<unknown bands>
#>                        r_function deprecated
#> 1 gee_image_normalized_difference      FALSE
#>                                            description
#> 1 Computes the normalized difference between two bands
```

The same algorithms are also available as `$` methods with their
original names (`img$normalizedDifference()`), which is handy to port
code from the JavaScript Code Editor or the Python client. The
[Introduction to
gee4r](https://cidree.github.io/gee4r/articles/introduction.html)
explains both styles.

### Find a dataset

[`gee_search_datasets()`](https://cidree.github.io/gee4r/reference/gee_search_datasets.md)
searches the Earth Engine data catalog by keywords. The `id` column is
what you give to the constructors:

``` r

gee_search_datasets("elevation", type = "image")
gee_search_datasets(c("sentinel-2", "level-2a"))
```

### Example 1: a value

The mean elevation of an area.
[`gee_get_info()`](https://cidree.github.io/gee4r/reference/gee_get_info.md)
sends the computation to Earth Engine and returns the result:

``` r

dem <- gee_image("USGS/SRTMGL1_003")
area <- c(-3.9, 40.3, -3.5, 40.6) # xmin, ymin, xmax, ymax in degrees

dem |>
  gee_image_reduce_region(reducer = gee_reducer_mean(), geometry = area, scale = 90) |>
  gee_get_info()
#> Object (1 property)
#> └─elevation: 658.1158
```

### Example 2: a map

A summer median of NDVI (a vegetation index) from Sentinel-2 images,
drawn on an interactive map. Earth Engine computes the map tiles as you
zoom and pan. A median composite has no footprint, so `center` gives the
area to zoom to (the figure is a screenshot of the interactive map):

``` r

ndvi <- gee_image_collection("COPERNICUS/S2_SR_HARMONIZED") |>
  gee_collection_filter_bounds(area) |>
  gee_collection_filter_date("2024-06-01", "2024-09-01") |>
  gee_collection_filter(gee_filter_lt("CLOUDY_PIXEL_PERCENTAGE", 20)) |>
  gee_collection_map(\(img) gee_image_normalized_difference(img, c("B8", "B4"))) |>
  gee_image_collection_median()

gee_map(ndvi, vis = list(min = 0, max = 0.8, palette = c("white", "darkgreen")), center = area)
```

![](figures/ndvi.jpg)

Map of the summer 2024 median NDVI around Madrid, from white (no
vegetation) to dark green

### Example 3: data in R

The same NDVI as a terra raster, and the borders of Spain as an sf
object:

``` r

ndvi_rast <- gee_as_terra(ndvi, region = area, scale = 20, crs = "EPSG:25830")
terra::plot(ndvi_rast)

spain <- gee_feature_collection("USDOS/LSIB_SIMPLE/2017") |>
  gee_collection_filter(gee_filter_eq("country_na", "Spain")) |>
  gee_as_sf()
```

## Where next

- [Introduction to
  gee4r](https://cidree.github.io/gee4r/articles/introduction.html): how
  the package works, the pipe and `$` styles, collections, band math,
  functions that run on the server, and reducers.
- [Getting results out of Earth
  Engine](https://cidree.github.io/gee4r/articles/getting-results.html):
  values, rasters, vector data, export tasks and downloads from Drive
  and Cloud Storage.
- [Making maps](https://cidree.github.io/gee4r/articles/maps.html):
  interactive maps with mapgl.
- [gee4r and
  rgee](https://cidree.github.io/gee4r/articles/rgee-comparison.html):
  for rgee users.
