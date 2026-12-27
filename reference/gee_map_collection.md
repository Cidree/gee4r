# Map the images of a collection one at a time

Creates a map with one layer per image of a collection, and a control to
choose which one is shown.
[`gee_map()`](https://cidree.github.io/gee4r/reference/gee_map.md) draws
a mosaic of the collection instead.

## Usage

``` r
gee_map_collection(
  x,
  vis = list(),
  center = TRUE,
  max_images = 20,
  style = NULL,
  engine = c("maplibre", "mapbox"),
  legend = FALSE,
  ...
)
```

## Arguments

- x:

  An `ImageCollection`.

- vis:

  Named list of visualization parameters. For images: `bands` (one or
  three band names), `min`, `max`, `gain`, `bias`, `gamma`, `palette` (R
  colors or hex codes, for one-band images), `opacity` and
  `force_rgb_output`. For features: `color`, `point_radius` and
  `stroke_width`. Names can also be given in camelCase.

  For images, `stretch = "percentile"` sets `min` and `max` to the 2nd
  and 98th percentiles of the pixels in `region` (one extra request).
  All the bands share the same range.

  For images with classes, such as land cover, `classes` is a data frame
  with the columns `value`, `color` and, optionally, `label` (used in
  legends). It replaces `palette`, `min` and `max`. Pixels with other
  values are transparent.

- center:

  Zoom to `x`? `TRUE` computes the bounds of `x` on the server (one
  extra request); `FALSE` shows the whole world. Can also be an sf
  object or bbox, or a bounding box `c(xmin, ymin, xmax, ymax)` (or
  terra `SpatExtent`) in degrees, to zoom to. It is also the area used
  by `stretch` (see `vis`).

- max_images:

  Maximum number of images to map. Each image needs one request. If the
  collection has more, only the first ones are mapped, with a warning.

- style:

  Map style passed to
  [`mapgl::maplibre()`](https://walker-data.com/mapgl/reference/maplibre.html)
  or
  [`mapgl::mapboxgl()`](https://walker-data.com/mapgl/reference/mapboxgl.html),
  e.g. `mapgl::carto_style("positron")` or
  `mapgl::mapbox_style("satellite")`. Defaults to mapgl's default style.

- engine:

  Map library: `"maplibre"` (MapLibre GL, no account needed) or
  `"mapbox"` (Mapbox GL JS, needs a Mapbox access token in the
  `MAPBOX_PUBLIC_TOKEN` environment variable or the `access_token`
  argument).

- legend:

  Logical. Add a legend built from `vis`, shared by all the images? It
  needs `classes`, or a `palette`, and `min` and `max` (or `stretch`).

- ...:

  Further arguments passed to
  [`mapgl::maplibre()`](https://walker-data.com/mapgl/reference/maplibre.html)
  or
  [`mapgl::mapboxgl()`](https://walker-data.com/mapgl/reference/mapboxgl.html).

## Value

A mapgl map (htmlwidget).

## Details

Layers are named by the date of the image (`system:time_start`, in UTC),
followed by its id (`system:index`) when several images have the same
date, or by the id only when there is no date. The images keep the order
of the collection, and the first one is visible at the start.

With `vis = list(stretch = "percentile")`, all the images share one
range, which covers the 2nd to 98th percentiles of each of them, so
their colors can be compared. Mask the clouds first: they widen the
range.

## See also

Other mapping:
[`gee_add_layer()`](https://cidree.github.io/gee4r/reference/gee_add_layer.md),
[`gee_add_terrain()`](https://cidree.github.io/gee4r/reference/gee_add_terrain.md),
[`gee_map()`](https://cidree.github.io/gee4r/reference/gee_map.md),
[`gee_tile_url()`](https://cidree.github.io/gee4r/reference/gee_tile_url.md)

## Examples

``` r
if (FALSE) { # gee_is_initialized() && rlang::is_installed("mapgl", version = "0.5.2")
gee_image_collection("MODIS/061/MOD13Q1") |>
  gee_collection_filter_date("2024-01-01", "2024-06-01") |>
  gee_image_collection_select("NDVI") |>
  gee_map_collection(
    vis = list(min = 0, max = 9000, palette = c("white", "darkgreen")),
    center = c(-10, 36, 4, 44),
    legend = TRUE
  )
}
```
