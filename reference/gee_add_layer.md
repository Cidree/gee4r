# Add an Earth Engine layer to a mapgl map

Add an Earth Engine layer to a mapgl map

## Usage

``` r
gee_add_layer(
  map,
  x,
  vis = list(),
  name = NULL,
  opacity = 1,
  visible = TRUE,
  before_id = NULL,
  fit = FALSE
)
```

## Arguments

- map:

  A map created with
  [`mapgl::maplibre()`](https://walker-data.com/mapgl/reference/maplibre.html)
  or
  [`mapgl::mapboxgl()`](https://walker-data.com/mapgl/reference/mapboxgl.html),
  or a proxy in Shiny.

- x:

  An `Image`, `ImageCollection` (mosaicked), `FeatureCollection`,
  `Feature` or `Geometry`.

- vis:

  Named list of visualization parameters. For images: `bands` (one or
  three band names), `min`, `max`, `gain`, `bias`, `gamma`, `palette` (R
  colors or hex codes, for one-band images), `opacity` and
  `force_rgb_output`. For features: `color`, `point_radius` and
  `stroke_width`. Names can also be given in camelCase.

- name:

  Layer id (shown in layer controls). Generated when `NULL`.

- opacity:

  Layer opacity, between 0 and 1.

- visible:

  Logical. Is the layer visible initially?

- before_id:

  Optional id of an existing layer to insert the new layer below.

- fit:

  Logical. Zoom the map to the bounds of `x`? The bounds are computed on
  the server (one extra request).

## Value

The map, with the layer added.

## See also

Other mapping:
[`gee_map()`](https://cidree.github.io/gee4r/reference/gee_map.md),
[`gee_tile_url()`](https://cidree.github.io/gee4r/reference/gee_tile_url.md)

## Examples

``` r
if (FALSE) { # gee_is_initialized() && rlang::is_installed("mapgl")
dem <- gee_image("USGS/SRTMGL1_003")
mapgl::maplibre() |>
  gee_add_layer(dem, vis = list(min = 0, max = 3000), name = "dem")

# Any mapgl map, e.g. Mapbox (needs a Mapbox access token)
if (nzchar(Sys.getenv("MAPBOX_PUBLIC_TOKEN"))) {
  mapgl::mapboxgl(style = mapgl::mapbox_style("satellite")) |>
    gee_add_layer(dem, vis = list(min = 0, max = 3000), fit = TRUE)
}
}
```
