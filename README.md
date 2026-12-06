
<!-- README.md is generated from README.Rmd. Please edit that file -->

# gee4r <a href="https://cidree.github.io/gee4r/"><img src="man/figures/logo.png" align="right" height="139" alt="gee4r website" /></a>

<!-- badges: start -->

[![Lifecycle:
experimental](https://img.shields.io/badge/lifecycle-experimental-orange.svg)](https://lifecycle.r-lib.org/articles/stages.html#experimental)
[![License: GPL
v3](https://img.shields.io/badge/License-GPLv3-blue.svg)](https://github.com/Cidree/gee4r/blob/main/LICENSE.md)
[![R-CMD-check](https://github.com/Cidree/gee4r/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/Cidree/gee4r/actions/workflows/R-CMD-check.yaml)
<!-- badges: end -->

**{gee4r}** is a native R client for [Google Earth
Engine](https://earthengine.google.com). It talks directly to the Earth
Engine REST API with **{httr2}**, so there is no Python or `reticulate`
involved, and it connects Earth Engine with R’s spatial ecosystem:
**{terra}** for rasters, **{sf}** and **{duckspatial}** for vector data,
and **{mapgl}** for interactive maps.

### How it works

Earth Engine objects in gee4r are **lazy expression graphs** built as S7
objects. Nothing is computed while you build them: each function adds a
node to the graph, and the graph is serialized and sent to Earth Engine
only when you ask for data (`gee_get_info()`, `gee_as_terra()`,
`gee_as_sf()`, …) or a map (`gee_map()`). The serialization is a port of
the one in the official Python client and produces the same requests.

The ~900 server algorithms (`Image.select`, `ImageCollection.median`,
`Reducer.mean`, …) are **generated automatically** from the Earth Engine
algorithm list, with their documentation. Algorithms added to Earth
Engine after a gee4r release can be called right away with `gee_call()`.

### Naming conventions

All functions use the `gee_` prefix. Generated functions are named after
the Earth Engine algorithm in snake_case: `Image.normalizedDifference`
becomes `gee_image_normalized_difference()`, and `Collection.filter`
becomes `gee_collection_filter()`. They are designed for the native
pipe:

``` r
ndvi <- gee_image("COPERNICUS/S2_SR_HARMONIZED/20240601T105031_20240601T105744_T30TVK") |>
  gee_image_normalized_difference(c("B8", "B4")) |>
  gee_image_rename("ndvi")
```

To port JavaScript or Python code, the same methods are available with
`$` and their original names, and static methods through the `gee`
object:

``` r
ndvi <- gee$Image("COPERNICUS/S2_SR_HARMONIZED/20240601T105031_20240601T105744_T30TVK")$
  normalizedDifference(c("B8", "B4"))$
  rename("ndvi")

gee$Reducer$mean()
```

## Installation

Install the development version from GitHub:

``` r
# install.packages("pak")
pak::pak("Cidree/gee4r")
```

## Authentication

You need a [Google Cloud project registered for Earth
Engine](https://code.earthengine.google.com/register). The easiest way
to log in on your computer is the [gcloud
CLI](https://cloud.google.com/sdk/docs/install):

``` bash
gcloud auth application-default login --scopes=https://www.googleapis.com/auth/earthengine,https://www.googleapis.com/auth/cloud-platform
```

Credentials created by the Earth Engine Python client
(`earthengine authenticate`), service account keys, and your own OAuth
client (`gee_auth(client = "client_secret.json")`) also work. See
`?gee_auth`.

``` r
library(gee4r)
gee_initialize(project = "my-project")
```

## Example

``` r
# Median NDVI of the summer 2024 around Madrid, as a terra raster
madrid <- c(-3.9, 40.3, -3.5, 40.6)

ndvi <- gee_image_collection("COPERNICUS/S2_SR_HARMONIZED") |>
  gee_collection_filter_bounds(madrid) |>
  gee_collection_filter_date("2024-06-01", "2024-09-01") |>
  gee_collection_filter(gee_filter_lt("CLOUDY_PIXEL_PERCENTAGE", 20)) |>
  gee_collection_map(\(img) img$normalizedDifference(c("B8", "B4"))) |>
  gee_image_collection_median()

r <- gee_as_terra(ndvi, region = madrid, scale = 20, crs = "EPSG:25830")

# Interactive map with mapgl
gee_map(ndvi, vis = list(min = 0, max = 0.8, palette = c("white", "darkgreen")))

# Country borders as sf
spain <- gee_feature_collection("USDOS/LSIB_SIMPLE/2017") |>
  gee_collection_filter(gee_filter_eq("country_na", "Spain")) |>
  gee_as_sf()
```

More in the articles: [Get
started](https://cidree.github.io/gee4r/articles/gee4r.html) (including
how to set up a Google Cloud project and credentials), [Introduction to
gee4r](https://cidree.github.io/gee4r/articles/introduction.html),
[Getting results out of Earth
Engine](https://cidree.github.io/gee4r/articles/getting-results.html),
[Making maps](https://cidree.github.io/gee4r/articles/maps.html) and
[gee4r and
rgee](https://cidree.github.io/gee4r/articles/rgee-comparison.html).

## Current limitations

- Downloads use the interactive endpoints of Earth Engine
  (`computePixels`, `computeFeatures`), which suit areas and tables that
  fit in a few hundred requests. Larger outputs go through export tasks
  (`gee_export_image_to_drive()`, …), which write to Drive, Cloud
  Storage or assets; `gee_task_download()` fetches the files from Drive
  or Cloud Storage.
- Uploading local data as Earth Engine assets is not available yet.
  Small sf objects are sent inside the requests
  (`gee_feature_collection(sf_object)`).

## Credits and disclaimer

- gee4r is not affiliated with, endorsed or sponsored by Google. Google
  Earth Engine is a trademark of Google LLC.
- gee4r collects no data: requests go only to Google APIs (and to the
  public dataset catalogs when searching), with your own credentials and
  Cloud project.
- Using Earth Engine requires a Google Cloud project registered for
  Earth Engine, and is subject to the [Earth Engine terms of
  service](https://earthengine.google.com/terms/), including the
  distinction between noncommercial and commercial use.
- The serialization of expressions, the promotion of arguments and the
  translation of R functions are ports of the [Earth Engine Python
  client](https://github.com/google/earthengine-api) (Apache License
  2.0, © Google LLC). See [`inst/COPYRIGHTS`](inst/COPYRIGHTS).
- The documentation of the generated functions is adapted from the
  [Earth Engine API
  reference](https://developers.google.com/earth-engine/apidocs) (©
  Google LLC, CC BY 4.0).
- The dataset catalogs searched by `gee_search_datasets()` are
  maintained by Samapriya Roy.

## Contributing

Bug reports and suggestions are welcome in the [issue
tracker](https://github.com/Cidree/gee4r/issues).
