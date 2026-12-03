# Introduction to gee4r

This article explains how gee4r works and the different ways to write
Earth Engine code with it: the pipe and `$` styles, the objects you can
create, filters, band math, R functions that run on the servers, and
reducers. It assumes you can already connect to Earth Engine (see [Get
started](https://cidree.github.io/gee4r/articles/gee4r.html)). Getting
results into R is covered in [Getting results out of Earth
Engine](https://cidree.github.io/gee4r/articles/getting-results.html),
and maps in [Making
maps](https://cidree.github.io/gee4r/articles/maps.html).

The code needs Earth Engine credentials, so it is not run when building
the article. The outputs shown that do not need the server (printing
objects, serializing them) are real.

``` r

library(gee4r)
gee_initialize(project = "my-project")
```

## How gee4r works

### Lazy expressions

An Earth Engine object in gee4r is not data: it is a description of a
computation. Each function call adds a node to an expression graph, and
nothing is sent to Earth Engine while you build it. Printing an object
shows the expression, without contacting the server:

``` r

dem <- gee_image("USGS/SRTMGL1_003")
slope <- gee_terrain_slope(dem)
slope
#> <gee Image>
#> Terrain.slope(input = Image.load(id = "USGS/SRTMGL1_003"))
```

The expression is evaluated by Earth Engine only when you ask for a
result:

- a value, with
  [`gee_get_info()`](https://cidree.github.io/gee4r/reference/gee_get_info.md);
- pixels or features in R, with
  [`gee_as_terra()`](https://cidree.github.io/gee4r/reference/gee_as_terra.md),
  [`gee_as_sf()`](https://cidree.github.io/gee4r/reference/gee_as_sf.md)
  or
  [`gee_as_duckspatial()`](https://cidree.github.io/gee4r/reference/gee_as_duckspatial.md);
- map tiles, with
  [`gee_map()`](https://cidree.github.io/gee4r/reference/gee_map.md),
  [`gee_add_layer()`](https://cidree.github.io/gee4r/reference/gee_add_layer.md)
  or
  [`gee_tile_url()`](https://cidree.github.io/gee4r/reference/gee_tile_url.md);
- a batch export, with
  [`gee_export_image_to_drive()`](https://cidree.github.io/gee4r/reference/gee_export_image.md)
  and the other export functions.

This is the same model as the JavaScript and Python clients: building
objects is free and fast, and the cost is paid when the request is made.
It also means that errors in a computation (a band that does not exist,
an invalid argument) usually show up when the result is requested, as an
error message from Earth Engine.

### What is sent to Earth Engine

When a result is requested, the graph is serialized to the JSON format
of the [Earth Engine REST
API](https://developers.google.com/earth-engine/reference/rest).
[`gee_serialize()`](https://cidree.github.io/gee4r/reference/gee_serialize.md)
shows it. The serialization is a port of the one in the official Python
client and produces the same JSON, which helps when comparing with code
written for other clients:

``` r

dem |>
  gee_image_select("elevation") |>
  gee_image_gt(1000) |>
  gee_serialize(pretty = TRUE)
#> {
#>   "result": "0",
#>   "values": {
#>     "0": {
#>       "functionInvocationValue": {
#>         "functionName": "Image.gt",
#>         "arguments": {
#>           "image1": {
#>             "functionInvocationValue": {
#>               "functionName": "Image.select",
#>               ...
```

### Generated functions

Earth Engine publishes the list of its server-side algorithms
(`Image.select`, `ImageCollection.median`, `Reducer.mean`, …) with their
arguments and documentation. gee4r generates an R function for each of
them, about 900 in total, named after the algorithm in snake_case with
the `gee_` prefix:

| Earth Engine algorithm | gee4r function |
|----|----|
| `Image.normalizedDifference` | [`gee_image_normalized_difference()`](https://cidree.github.io/gee4r/reference/gee_image_normalized_difference.md) |
| `ImageCollection.median` | [`gee_image_collection_median()`](https://cidree.github.io/gee4r/reference/gee_image_collection_median.md) |
| `Collection.filter` | [`gee_collection_filter()`](https://cidree.github.io/gee4r/reference/gee_collection_filter.md) |
| `Reducer.mean` | [`gee_reducer_mean()`](https://cidree.github.io/gee4r/reference/gee_reducer_mean.md) |
| `Terrain.slope` | [`gee_terrain_slope()`](https://cidree.github.io/gee4r/reference/gee_terrain_slope.md) |

Argument names are also converted to snake_case (`bandNames` is
`band_names`). Each function has a help page adapted from the Earth
Engine documentation, and
[`gee_algorithms()`](https://cidree.github.io/gee4r/reference/gee_algorithms.md)
searches them by name:

``` r

gee_algorithms("^Image\\.reduce")
#>                             name              returns
#> 1                   Image.reduce Image<unknown bands>
#> 2 Image.reduceConnectedComponents Image<unknown bands>
#> 3       Image.reduceNeighborhood Image<unknown bands>
#> 4             Image.reduceRegion   Dictionary<Object>
#> ...
```

Algorithms shared by images and feature collections live in the
`Collection` family
([`gee_collection_filter()`](https://cidree.github.io/gee4r/reference/gee_collection_filter.md),
[`gee_collection_map()`](https://cidree.github.io/gee4r/reference/gee_collection_map.md),
[`gee_collection_size()`](https://cidree.github.io/gee4r/reference/gee_collection_size.md),
…), and those shared by images and features in the `Element` family
([`gee_element_set()`](https://cidree.github.io/gee4r/reference/gee_element_set.md),
[`gee_element_get()`](https://cidree.github.io/gee4r/reference/gee_element_get.md),
…).

Earth Engine adds algorithms over time.
[`gee_call()`](https://cidree.github.io/gee4r/reference/gee_call.md)
calls any algorithm by name, including those added after your version of
gee4r was released:

``` r

gee_call("Image.select", "USGS/SRTMGL1_003", list("elevation"))
#> <gee Image>
#> Image.select(input = Image.load(id = "USGS/SRTMGL1_003"), bandSelectors =
#>   ["elevation"])
```

### Argument promotion

Arguments are converted to the type each algorithm expects, as in the
other clients: an asset ID becomes an `Image` where an image is expected
(see the
[`gee_call()`](https://cidree.github.io/gee4r/reference/gee_call.md)
example above), a number becomes a constant image in image arithmetic, a
date string becomes a date, and a bounding box becomes a geometry.

## Two ways to write code

gee4r offers two styles, which build exactly the same expressions and
can be mixed freely.

### Functions and the pipe

Every algorithm is an R function whose first argument is the object it
works on, so computations chain with the native pipe:

``` r

ndvi <- gee_image_collection("COPERNICUS/S2_SR_HARMONIZED") |>
  gee_collection_filter_date("2024-06-01", "2024-09-01") |>
  gee_collection_filter_bounds(c(-3.9, 40.3, -3.5, 40.6)) |>
  gee_collection_map(\(img) gee_image_normalized_difference(img, c("B8", "B4"))) |>
  gee_image_collection_median()
```

This style is the most idiomatic in R: functions have help pages
([`?gee_image_normalized_difference`](https://cidree.github.io/gee4r/reference/gee_image_normalized_difference.md)),
argument names autocomplete in the IDE, and the names say which type of
object each function expects.

### `$` methods

The same algorithms are available as methods with their original
camelCase names, as in the JavaScript and Python clients. Constructors
and static methods live in the `gee` object, which plays the role of
`ee`:

``` r

ndvi <- gee$ImageCollection("COPERNICUS/S2_SR_HARMONIZED")$
  filterDate("2024-06-01", "2024-09-01")$
  filterBounds(gee$Geometry$Rectangle(c(-3.9, 40.3, -3.5, 40.6)))$
  map(\(img) img$normalizedDifference(c("B8", "B4")))$
  median()
```

This style makes it easy to port code from the Code Editor, the Python
client or rgee: in most cases, replace `ee` with `gee` and JavaScript
functions with R functions. Methods autocomplete after `$` too.
Arguments can be given by position or by name, with either the camelCase
or the snake_case name.

Static methods and constructors follow the same pattern:

``` r

gee$Reducer$mean()
gee$Filter$eq("country_na", "Spain")
gee$Geometry$Point(c(-3.7, 40.4))
```

### Mixing both

Both styles produce the same expression, so you can use whichever reads
better at each step:

``` r

a <- dem |> gee_image_select("elevation") |> gee_image_gt(1000)
b <- dem$select("elevation")$gt(1000)

identical(gee_serialize(a), gee_serialize(b))
#> [1] TRUE
```

A common combination is the pipe for the main steps and `$` inside short
functions:

``` r

s2 <- gee_image_collection("COPERNICUS/S2_SR_HARMONIZED") |>
  gee_collection_filter_date("2024-06-01", "2024-09-01") |>
  gee_collection_map(\(img) img$normalizedDifference(c("B8", "B4"))$rename("ndvi"))
```

## Earth Engine objects

### Constructors

| Constructor | Creates | From |
|----|----|----|
| [`gee_image()`](https://cidree.github.io/gee4r/reference/gee_image.md) | `Image` | An asset ID, a number (constant image), or nothing |
| [`gee_image_collection()`](https://cidree.github.io/gee4r/reference/gee_image_collection.md) | `ImageCollection` | An asset ID or a list of images |
| [`gee_feature()`](https://cidree.github.io/gee4r/reference/gee_feature.md) | `Feature` | A geometry (or sf object) and a list of properties |
| [`gee_feature_collection()`](https://cidree.github.io/gee4r/reference/gee_feature_collection.md) | `FeatureCollection` | An asset ID, an sf data frame, or a list of features |
| [`gee_geometry()`](https://cidree.github.io/gee4r/reference/gee_geometry.md) | `Geometry` | sf/sfc/sfg objects, [`sf::st_bbox()`](https://r-spatial.github.io/sf/reference/st_bbox.html), [`terra::SpatExtent`](https://rspatial.github.io/terra/reference/SpatExtent-class.html), [`terra::SpatVector`](https://rspatial.github.io/terra/reference/SpatVector-class.html), `duckspatial_df`, `c(xmin, ymin, xmax, ymax)`, GeoJSON |
| [`gee_geometry_point()`](https://cidree.github.io/gee4r/reference/gee_geometry_constructors.md), [`gee_geometry_rectangle()`](https://cidree.github.io/gee4r/reference/gee_geometry_constructors.md), [`gee_geometry_polygon()`](https://cidree.github.io/gee4r/reference/gee_geometry_constructors.md), … | `Geometry` | Coordinates |
| [`gee_number()`](https://cidree.github.io/gee4r/reference/gee_primitives.md), [`gee_string()`](https://cidree.github.io/gee4r/reference/gee_primitives.md), [`gee_list()`](https://cidree.github.io/gee4r/reference/gee_primitives.md), [`gee_dictionary()`](https://cidree.github.io/gee4r/reference/gee_primitives.md), [`gee_date()`](https://cidree.github.io/gee4r/reference/gee_primitives.md) | Primitives | R values |

Primitive constructors are useful to call methods on server-side values,
for example to treat the result of an algorithm as a number:

``` r

gee_number(5) * 2 + 1
#> <gee Number>
#> Number.add(left = Number.multiply(left = 5, right = 2), right = 1)

gee_date("2024-06-01")$advance(1, "month")
```

### Spatial data from R

Wherever Earth Engine expects a geometry (filters, clipping, regions to
reduce or download), you can give R spatial objects directly: sf
objects, bounding boxes from
[`sf::st_bbox()`](https://r-spatial.github.io/sf/reference/st_bbox.html),
terra extents and vectors, `duckspatial_df` tables, or a numeric vector
`c(xmin, ymin, xmax, ymax)` in longitude/latitude:

``` r

madrid <- sf::st_bbox(c(xmin = -3.9, ymin = 40.3, xmax = -3.5, ymax = 40.6), crs = 4326)

ndvi |> gee_image_clip(madrid)
```

[`gee_feature_collection()`](https://cidree.github.io/gee4r/reference/gee_feature_collection.md)
converts an sf data frame, with its attributes, into a
`FeatureCollection`:

``` r

plots <- sf::read_sf("plots.gpkg")
plots_ee <- gee_feature_collection(plots)
```

These data travel inside every request that uses them, so this is meant
for small data (up to a few thousand simple features). Larger tables
should be uploaded as Earth Engine assets.

## Working with collections

### Filtering

Image and feature collections are filtered by date, location and
properties. The helpers
[`gee_collection_filter_date()`](https://cidree.github.io/gee4r/reference/gee_collection_filter_date.md)
and
[`gee_collection_filter_bounds()`](https://cidree.github.io/gee4r/reference/gee_collection_filter_bounds.md)
cover the most common cases, and
[`gee_collection_filter()`](https://cidree.github.io/gee4r/reference/gee_collection_filter.md)
takes any filter:

``` r

s2 <- gee_image_collection("COPERNICUS/S2_SR_HARMONIZED") |>
  gee_collection_filter_date("2024-06-01", "2024-09-01") |>
  gee_collection_filter_bounds(madrid) |>
  gee_collection_filter(gee_filter_lt("CLOUDY_PIXEL_PERCENTAGE", 20))
```

Filters are built with the `gee_filter_*()` functions: comparisons on
properties
([`gee_filter_eq()`](https://cidree.github.io/gee4r/reference/gee_filters.md),
[`gee_filter_neq()`](https://cidree.github.io/gee4r/reference/gee_filters.md),
[`gee_filter_lt()`](https://cidree.github.io/gee4r/reference/gee_filters.md),
[`gee_filter_gt()`](https://cidree.github.io/gee4r/reference/gee_filters.md),
[`gee_filter_in_list()`](https://cidree.github.io/gee4r/reference/gee_filters.md),
…), dates
([`gee_filter_date()`](https://cidree.github.io/gee4r/reference/gee_filter_date.md),
[`gee_filter_calendar_range()`](https://cidree.github.io/gee4r/reference/gee_filter_calendar_range.md),
[`gee_filter_day_of_year()`](https://cidree.github.io/gee4r/reference/gee_filter_day_of_year.md)),
space
([`gee_filter_bounds()`](https://cidree.github.io/gee4r/reference/gee_filter_bounds.md),
[`gee_filter_intersects()`](https://cidree.github.io/gee4r/reference/gee_filter_intersects.md),
[`gee_filter_within_distance()`](https://cidree.github.io/gee4r/reference/gee_filter_within_distance.md)),
strings
([`gee_filter_string_contains()`](https://cidree.github.io/gee4r/reference/gee_filter_string_contains.md),
…), and combinations
([`gee_filter_and()`](https://cidree.github.io/gee4r/reference/gee_filter_and.md),
[`gee_filter_or()`](https://cidree.github.io/gee4r/reference/gee_filter_and.md),
[`gee_filter_not()`](https://cidree.github.io/gee4r/reference/gee_filter_not.md)):

``` r

summer_clear <- gee_filter_and(
  gee_filter_calendar_range(6, 8, "month"),
  gee_filter_lt("CLOUDY_PIXEL_PERCENTAGE", 20)
)

gee_image_collection("COPERNICUS/S2_SR_HARMONIZED") |>
  gee_collection_filter_bounds(madrid) |>
  gee_collection_filter(summer_clear)
```

### Sorting, limiting and selecting

``` r

least_cloudy <- s2 |>
  gee_collection_sort("CLOUDY_PIXEL_PERCENTAGE") |>
  gee_collection_first()

s2 |> gee_collection_limit(10)
s2 |> gee_image_collection_select(c("B4", "B8"), new_names = c("red", "nir"))
s2 |> gee_collection_size() |> gee_get_info()
```

[`gee_collection_first()`](https://cidree.github.io/gee4r/reference/gee_collection_first.md)
returns an `Image` for image collections and a `Feature` for feature
collections, so its result can be used with image or feature functions.

## Band math

Images and numbers work with R’s arithmetic, comparison and logical
operators and with math functions. Each one builds the matching Earth
Engine algorithm (`nir - red` is `gee_image_subtract(nir, red)`,
`sqrt(x)` is `gee_image_sqrt(x)`); see
[`?gee_operators`](https://cidree.github.io/gee4r/reference/gee_operators.md)
for the full list:

``` r

img <- least_cloudy
nir <- gee_image_select(img, "B8")
red <- gee_image_select(img, "B4")

ndvi <- (nir - red) / (nir + red)
vegetation <- ndvi > 0.4 & dem < 1000
```

Numbers are converted to constant images, so `dem * 0.3048` or
`dem > 1000` work as expected.

For longer formulas,
[`gee_image_expression()`](https://cidree.github.io/gee4r/reference/gee_image_expression.md)
evaluates an expression written as a string, as `$expression()` does in
the other clients:

``` r

evi <- gee_image_expression(
  img,
  "2.5 * (NIR - RED) / (NIR + 6 * RED - 7.5 * BLUE + 1)",
  map = list(NIR = img$select("B8"), RED = img$select("B4"), BLUE = img$select("B2"))
)
```

Bands are selected with
[`gee_image_select()`](https://cidree.github.io/gee4r/reference/gee_image_select.md),
renamed with
[`gee_image_rename()`](https://cidree.github.io/gee4r/reference/gee_image_rename.md),
and combined with
[`gee_image_add_bands()`](https://cidree.github.io/gee4r/reference/gee_image_add_bands.md).
Masks are applied with
[`gee_image_update_mask()`](https://cidree.github.io/gee4r/reference/gee_image_update_mask.md):

``` r

ndvi <- ndvi |> gee_image_rename("ndvi")
img_ndvi <- img |> gee_image_add_bands(ndvi)
ndvi_low <- ndvi |> gee_image_update_mask(dem < 1000)
```

## R functions that run on the server

[`gee_collection_map()`](https://cidree.github.io/gee4r/reference/gee_collection_map.md)
applies a function to every element of a collection, and
[`gee_collection_iterate()`](https://cidree.github.io/gee4r/reference/gee_collection_iterate.md)
accumulates a result over a collection. The functions are written in R,
but they run on the Earth Engine servers.

To make this possible, gee4r calls your function **once**, with a
placeholder Earth Engine object as argument, and records the operations
it applies. The recorded expression becomes an Earth Engine function
definition, exactly as the Python client does:

``` r

gee_image_collection("COPERNICUS/S2_SR_HARMONIZED") |>
  gee_collection_map(\(img) img$normalizedDifference(c("B8", "B4")))
#> <gee ImageCollection>
#> Collection.map(collection = ImageCollection.load(id =
#>   "COPERNICUS/S2_SR_HARMONIZED"), baseAlgorithm = function(_MAPPING_VAR_0_0)
#>   Image.normalizedDifference(input = _MAPPING_VAR_0_0, bandNames = ["B8",
#>   ...
```

A cloud mask for Sentinel-2, using the scene classification band:

``` r

mask_clouds <- function(img) {
  scl <- img$select("SCL")
  clear <- scl != 3 & scl != 8 & scl != 9 & scl != 10
  img$updateMask(clear)
}

s2_clear <- s2 |> gee_collection_map(mask_clouds)
```

Because the function is called only once, with a placeholder, it must
use only Earth Engine operations on its arguments. In particular:

- R `if`, `for` and `while` cannot depend on server values (the
  placeholder has no value). Use server-side conditionals such as
  [`gee_algorithms_if()`](https://cidree.github.io/gee4r/reference/gee_algorithms_if.md)
  (`gee$Algorithms$If()`), or masks.
- Functions from other packages (e.g. `terra::` or `dplyr::`) cannot be
  applied to the elements.
- R values from the enclosing environment (numbers, strings, other Earth
  Engine objects) can be used: they are captured in the expression.

``` r

# Add a property with the date and keep the original image
add_date <- function(img) {
  img$set("date", img$date()$format("YYYY-MM-dd"))
}

# Iterate: collect the dates of the images in a list
s2 |>
  gee_collection_limit(3) |>
  gee_collection_iterate(\(img, prev) gee_list(prev)$add(img$date()), list())
```

The result of
[`gee_collection_iterate()`](https://cidree.github.io/gee4r/reference/gee_collection_iterate.md)
is a generic object; cast it (e.g. with
[`gee_list()`](https://cidree.github.io/gee4r/reference/gee_primitives.md)
or
[`gee_number()`](https://cidree.github.io/gee4r/reference/gee_primitives.md))
to use the methods of its type.

## Reducers

Reducers summarize data: over time (all the images of a collection into
one image), over space (the pixels of an image within a region), or over
the features of a collection. They are created with the
`gee_reducer_*()` functions (or `gee$Reducer$...`):

``` r

# Over time: one value per pixel
s2_clear |> gee_image_collection_median()
s2_clear |> gee_image_collection_reduce(gee_reducer_percentile(c(10, 90)))

# Over space: one value per band, for a region
dem |>
  gee_image_reduce_region(reducer = gee_reducer_mean(), geometry = madrid, scale = 90)

# Over space, for many regions: one row per feature
dem |>
  gee_image_reduce_regions(collection = plots_ee, reducer = gee_reducer_mean(), scale = 30)

# Over the features of a collection
plots_ee |> gee_collection_aggregate_mean("area")
```

Reducers can be combined to compute several statistics at once:

``` r

mean_sd <- gee_reducer_combine(gee_reducer_mean(), gee_reducer_std_dev(), shared_inputs = TRUE)

dem |> gee_image_reduce_region(reducer = mean_sd, geometry = madrid, scale = 90)
```

## Inspecting objects

[`gee_get_info()`](https://cidree.github.io/gee4r/reference/gee_get_info.md)
(or `$getInfo()`) computes any object and returns its value. Metadata of
images, collections and features come back as lists that print as a
tree:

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

They are regular lists: use `$` and `[[` to get elements, and
[`unclass()`](https://rdrr.io/r/base/class.html) to drop the tree
printing.
[`gee_view_info()`](https://cidree.github.io/gee4r/reference/gee_view_info.md)
opens them as a collapsible tree in the Viewer (it needs the listviewer
package). See [Getting results out of Earth
Engine](https://cidree.github.io/gee4r/articles/getting-results.html)
for more.

``` r

info <- gee_get_info(dem)
info$bands[[1]]$crs
#> [1] "EPSG:4326"

gee_view_info(dem)
```

## Options

| Option | Default | Effect |
|----|----|----|
| `gee4r.project` | `NULL` | Project used by [`gee_initialize()`](https://cidree.github.io/gee4r/reference/gee_initialize.md) when `project` is not given (also `EARTHENGINE_PROJECT`) |
| `gee4r.quiet` | `FALSE` | Silence messages and progress bars |
| `gee4r.max_active` | `4` | Parallel requests in [`gee_as_terra()`](https://cidree.github.io/gee4r/reference/gee_as_terra.md) |
| `gee4r.info_max_depth`, `gee4r.info_max_items` |  | How much of a [`gee_get_info()`](https://cidree.github.io/gee4r/reference/gee_get_info.md) tree is printed |

``` r

options(gee4r.quiet = TRUE, gee4r.max_active = 8)
```
