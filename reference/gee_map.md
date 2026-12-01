# Map Earth Engine objects with mapgl

Creates a
[`mapgl::maplibre()`](https://walker-data.com/mapgl/reference/maplibre.html)
map, adds `x` as a layer and zooms to it. More layers can be added with
[`gee_add_layer()`](https://cidree.github.io/gee4r/reference/gee_add_layer.md)
and any mapgl function.

## Usage

``` r
gee_map(x = NULL, vis = list(), name = NULL, center = TRUE, style = NULL, ...)
```

## Arguments

- x:

  Optional Earth Engine object to add (see
  [`gee_tile_url()`](https://cidree.github.io/gee4r/reference/gee_tile_url.md)).

- vis:

  Named list of visualization parameters. For images: `bands` (one or
  three band names), `min`, `max`, `gain`, `bias`, `gamma`, `palette` (R
  colors or hex codes, for one-band images), `opacity` and
  `force_rgb_output`. For features: `color`, `point_radius` and
  `stroke_width`. Names can also be given in camelCase.

- name:

  Layer id (shown in layer controls). Generated when `NULL`.

- center:

  Zoom to `x`? `TRUE` computes the bounds of `x` on the server (one
  extra request); `FALSE` shows the whole world. Can also be a spatial
  object or a bounding box `c(xmin, ymin, xmax, ymax)` to zoom to.

- style:

  Map style passed to
  [`mapgl::maplibre()`](https://walker-data.com/mapgl/reference/maplibre.html).
  Defaults to mapgl's default style.

- ...:

  Further arguments passed to
  [`mapgl::maplibre()`](https://walker-data.com/mapgl/reference/maplibre.html).

## Value

A mapgl map (htmlwidget).

## See also

Other mapping:
[`gee_add_layer()`](https://cidree.github.io/gee4r/reference/gee_add_layer.md),
[`gee_tile_url()`](https://cidree.github.io/gee4r/reference/gee_tile_url.md)

## Examples

``` r
if (FALSE) { # gee_is_initialized() && rlang::is_installed("mapgl")
gee_image("USGS/SRTMGL1_003") |>
  gee_map(vis = list(min = 0, max = 3000, palette = c("darkgreen", "khaki", "brown")))
}
```
