# Tile URL of an Earth Engine object

Creates an Earth Engine map and returns its XYZ tile URL template
(`.../tiles/{z}/{x}/{y}`), which can be used with any web map library.
Used by
[`gee_add_layer()`](https://cidree.github.io/gee4r/reference/gee_add_layer.md).

## Usage

``` r
gee_tile_url(x, vis = list())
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

## Value

A string with the tile URL template.

## See also

Other mapping:
[`gee_add_layer()`](https://cidree.github.io/gee4r/reference/gee_add_layer.md),
[`gee_map()`](https://cidree.github.io/gee4r/reference/gee_map.md)

## Examples

``` r
if (FALSE) { # gee_is_initialized()
gee_image("USGS/SRTMGL1_003") |>
  gee_tile_url(vis = list(min = 0, max = 3000, palette = c("white", "brown")))
}
```
