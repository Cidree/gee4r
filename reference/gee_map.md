# Map Earth Engine objects with mapgl

Creates a
[`mapgl::maplibre()`](https://walker-data.com/mapgl/reference/maplibre.html)
or
[`mapgl::mapboxgl()`](https://walker-data.com/mapgl/reference/mapboxgl.html)
map, adds `x` as a layer and zooms to it. More layers can be added with
[`gee_add_layer()`](https://cidree.github.io/gee4r/reference/gee_add_layer.md)
and any mapgl function.

## Usage

``` r
gee_map(
  x = NULL,
  vis = list(),
  name = NULL,
  center = TRUE,
  style = NULL,
  engine = c("maplibre", "mapbox"),
  ...
)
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
  extra request); `FALSE` shows the whole world. Can also be an sf
  object or bbox, or a bounding box `c(xmin, ymin, xmax, ymax)` (or
  terra `SpatExtent`) in degrees, to zoom to.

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

- ...:

  Further arguments passed to
  [`mapgl::maplibre()`](https://walker-data.com/mapgl/reference/maplibre.html)
  or
  [`mapgl::mapboxgl()`](https://walker-data.com/mapgl/reference/mapboxgl.html).

## Value

A mapgl map (htmlwidget).

## See also

Other mapping:
[`gee_add_layer()`](https://cidree.github.io/gee4r/reference/gee_add_layer.md),
[`gee_tile_url()`](https://cidree.github.io/gee4r/reference/gee_tile_url.md)

## Examples

``` r
if (FALSE) { # gee_is_initialized() && rlang::is_installed("mapgl")
dem <- gee_image("USGS/SRTMGL1_003")
gee_map(dem, vis = list(min = 0, max = 3000, palette = c("darkgreen", "khaki", "brown")))

if (nzchar(Sys.getenv("MAPBOX_PUBLIC_TOKEN"))) {
  gee_map(dem, vis = list(min = 0, max = 3000), engine = "mapbox")
}
}
```
