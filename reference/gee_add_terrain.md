# Add 3D terrain from an Earth Engine elevation model

Raises the surface of a mapgl map with the elevations of an Earth Engine
image, so that all the layers of the map are draped over it. Tilt the
map with the `pitch` argument of
[`gee_map()`](https://cidree.github.io/gee4r/reference/gee_map.md), or
with the right mouse button.

## Usage

``` r
gee_add_terrain(map, x, exaggeration = 1)
```

## Arguments

- map:

  A map created with
  [`gee_map()`](https://cidree.github.io/gee4r/reference/gee_map.md),
  [`mapgl::maplibre()`](https://walker-data.com/mapgl/reference/maplibre.html)
  or
  [`mapgl::mapboxgl()`](https://walker-data.com/mapgl/reference/mapboxgl.html).
  Shiny proxies are not supported.

- x:

  An `Image`, or an `ImageCollection` (mosaicked), with elevations in
  meters in its first band. Pixels without data are drawn at 0 m.

- exaggeration:

  Vertical exaggeration: 1 is the real scale.

## Value

The map, with the terrain added.

## Details

The elevations are encoded by Earth Engine as colors, in steps of 0.1 m,
and read by the browser as the map moves. As with any other layer, these
tiles are billed to your project (see
[`gee_tile_url()`](https://cidree.github.io/gee4r/reference/gee_tile_url.md)).

A map has only one terrain: a second call replaces the first one.

## See also

Other mapping:
[`gee_add_layer()`](https://cidree.github.io/gee4r/reference/gee_add_layer.md),
[`gee_map()`](https://cidree.github.io/gee4r/reference/gee_map.md),
[`gee_map_collection()`](https://cidree.github.io/gee4r/reference/gee_map_collection.md),
[`gee_tile_url()`](https://cidree.github.io/gee4r/reference/gee_tile_url.md)

## Examples

``` r
if (FALSE) { # gee_is_initialized() && rlang::is_installed("mapgl")
dem <- gee_image("USGS/SRTMGL1_003")
gee_map(
  dem,
  vis = list(min = 500, max = 2500, palette = c("darkgreen", "khaki", "brown", "white")),
  center = c(-4.95, 43.1, -4.65, 43.3),
  pitch = 60
) |>
  gee_add_terrain(dem, exaggeration = 1.5)
}
```
