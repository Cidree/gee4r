# Tile URL of an Earth Engine object

Creates an Earth Engine map and returns its XYZ tile URL template
(`.../tiles/{z}/{x}/{y}`), which can be used with any web map library.
Used by
[`gee_add_layer()`](https://cidree.github.io/gee4r/reference/gee_add_layer.md).

## Usage

``` r
gee_tile_url(x, vis = list(), region = NULL)
```

## Arguments

- x:

  An `Image`, `ImageCollection` (mosaicked), `FeatureCollection`,
  `Feature` or `Geometry`.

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

- region:

  Area used by `stretch`: a bounding box `c(xmin, ymin, xmax, ymax)` in
  degrees, an sf or terra object, or an Earth Engine geometry. Defaults
  to the bounds of `x`.

## Value

A string with the tile URL template.

## Details

The tiles can be fetched without credentials while the map is valid:
anyone with the URL, or with a saved map widget that contains it, can
load them, and the requests are billed to your project.

## See also

Other mapping:
[`gee_add_layer()`](https://cidree.github.io/gee4r/reference/gee_add_layer.md),
[`gee_add_terrain()`](https://cidree.github.io/gee4r/reference/gee_add_terrain.md),
[`gee_map()`](https://cidree.github.io/gee4r/reference/gee_map.md),
[`gee_map_collection()`](https://cidree.github.io/gee4r/reference/gee_map_collection.md)

## Examples

``` r
if (FALSE) { # gee_is_initialized()
gee_image("USGS/SRTMGL1_003") |>
  gee_tile_url(vis = list(min = 0, max = 3000, palette = c("white", "brown")))
}
```
