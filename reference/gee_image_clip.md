# Clip an image to a geometry

Masks the pixels of an image outside a geometry. The output image keeps
the bands and metadata of the input. As in the Python client, `geometry`
is converted with
[`gee_geometry()`](https://cidree.github.io/gee4r/reference/gee_geometry.md),
so sf objects and bounding boxes can be used directly. To clip to a
`FeatureCollection`, use
[`gee_image_clip_to_collection()`](https://cidree.github.io/gee4r/reference/gee_image_clip_to_collection.md).

## Usage

``` r
gee_image_clip(x, geometry)
```

## Arguments

- x:

  An `Image`.

- geometry:

  A `Geometry` or `Feature`, or any value accepted by
  [`gee_geometry()`](https://cidree.github.io/gee4r/reference/gee_geometry.md):
  an sf/sfc/sfg object, an
  [`sf::st_bbox()`](https://r-spatial.github.io/sf/reference/st_bbox.html),
  a
  [`terra::SpatExtent`](https://rspatial.github.io/terra/reference/SpatExtent-class.html),
  a bounding box `c(xmin, ymin, xmax, ymax)` in degrees, or a GeoJSON
  geometry.

## Value

A lazy `Image`.

## See also

Other image helpers:
[`gee_image_expression()`](https://cidree.github.io/gee4r/reference/gee_image_expression.md),
[`gee_image_rename()`](https://cidree.github.io/gee4r/reference/gee_image_rename.md),
[`gee_image_select()`](https://cidree.github.io/gee4r/reference/gee_image_select.md)

## Examples

``` r
dem <- gee_image("USGS/SRTMGL1_003")
gee_image_clip(dem, c(-3.9, 40.3, -3.5, 40.6))
#> <gee Image>
#> Image.clip(input = Image.load(id = "USGS/SRTMGL1_003"), geometry =
#>   GeometryConstructors.Polygon(coordinates = [[[-3.9, 40.6], [-3.9, 40.3],
#>   [-3.5, 40.3], [-3.5, 40.6]]], geodesic = false))
gee_image_clip(dem, gee_geometry_point(c(-3.7, 40.4))$buffer(1000))
#> <gee Image>
#> Image.clip(input = Image.load(id = "USGS/SRTMGL1_003"), geometry =
#>   Geometry.buffer(geometry = GeometryConstructors.Point(coordinates = [-3.7,
#>   40.4]), distance = 1000))
```
