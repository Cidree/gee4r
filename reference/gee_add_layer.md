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
  fit = FALSE,
  legend = FALSE,
  region = NULL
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

  For images, `stretch = "percentile"` sets `min` and `max` to the 2nd
  and 98th percentiles of the pixels in `region` (one extra request).
  All the bands share the same range.

  For images with classes, such as land cover, `classes` is a data frame
  with the columns `value`, `color` and, optionally, `label` (used in
  legends). It replaces `palette`, `min` and `max`. Pixels with other
  values are transparent.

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

- legend:

  Logical. Add a legend built from `vis`? Only for images drawn with
  `classes`, or with a `palette`, and `min` and `max` (or `stretch`).
  Its title is `name`, or the band when there is no name.

- region:

  Area used by `stretch`: a bounding box `c(xmin, ymin, xmax, ymax)` in
  degrees, an sf or terra object, or an Earth Engine geometry. Defaults
  to the bounds of `x`.

## Value

The map, with the layer added.

## See also

Other mapping:
[`gee_add_terrain()`](https://cidree.github.io/gee4r/reference/gee_add_terrain.md),
[`gee_map()`](https://cidree.github.io/gee4r/reference/gee_map.md),
[`gee_map_collection()`](https://cidree.github.io/gee4r/reference/gee_map_collection.md),
[`gee_tile_url()`](https://cidree.github.io/gee4r/reference/gee_tile_url.md)

## Examples

``` r
if (FALSE) { # gee_is_initialized() && rlang::is_installed("mapgl")
dem <- gee_image("USGS/SRTMGL1_003")
mapgl::maplibre() |>
  gee_add_layer(dem, vis = list(min = 0, max = 3000), name = "dem")

# Range computed from the pixels in an area, and a legend
mapgl::maplibre(bounds = c(-4.5, 40, -3, 41)) |>
  gee_add_layer(
    dem,
    vis = list(stretch = "percentile", palette = c("darkgreen", "khaki", "brown")),
    region = c(-4.5, 40, -3, 41),
    name = "Elevation (m)",
    legend = TRUE
  )

# Classes, with their colors and labels
forest <- data.frame(
  value = c(10, 95), color = c("darkgreen", "turquoise"), label = c("Trees", "Mangroves")
)
mapgl::maplibre(bounds = c(-4.5, 40, -3, 41)) |>
  gee_add_layer(
    gee_image("ESA/WorldCover/v200/2021"),
    vis = list(classes = forest),
    name = "Forest",
    legend = TRUE
  )

# Any mapgl map, e.g. Mapbox (needs a Mapbox access token)
if (nzchar(Sys.getenv("MAPBOX_PUBLIC_TOKEN"))) {
  mapgl::mapboxgl(style = mapgl::mapbox_style("satellite")) |>
    gee_add_layer(dem, vis = list(min = 0, max = 3000), fit = TRUE)
}
}
```
