# Constructors for Earth Engine geometries

Client-side helpers equivalent to `ee.Geometry.Point()`,
`ee.Geometry.Polygon()`, ... in the JavaScript and Python clients.
Coordinates are longitude/latitude unless `proj` is given, and can be a
numeric vector (`c(x1, y1, x2, y2, ...)`), a two-column matrix, or
nested lists in GeoJSON layout.

## Usage

``` r
gee_geometry_point(coords, proj = NULL)

gee_geometry_multi_point(coords, proj = NULL)

gee_geometry_line_string(
  coords,
  proj = NULL,
  geodesic = NULL,
  max_error = NULL
)

gee_geometry_linear_ring(
  coords,
  proj = NULL,
  geodesic = NULL,
  max_error = NULL
)

gee_geometry_multi_line_string(
  coords,
  proj = NULL,
  geodesic = NULL,
  max_error = NULL
)

gee_geometry_polygon(
  coords,
  proj = NULL,
  geodesic = NULL,
  max_error = NULL,
  even_odd = NULL
)

gee_geometry_multi_polygon(
  coords,
  proj = NULL,
  geodesic = NULL,
  max_error = NULL,
  even_odd = NULL
)

gee_geometry_rectangle(coords, proj = NULL, geodesic = NULL, even_odd = NULL)

gee_geometry_bbox(west, south, east, north)
```

## Arguments

- coords:

  Coordinates (see Description).

- proj:

  Optional projection of the coordinates, e.g. `"EPSG:3857"`.

- geodesic:

  Optional logical. Geodesic (`TRUE`) or planar (`FALSE`) edges.

- max_error:

  Optional maximum error when reprojecting the geometry.

- even_odd:

  Optional logical. Even/odd rule for polygon interiors.

- west, south, east, north:

  Bounds of a longitude/latitude rectangle.

## Value

A lazy Earth Engine `Geometry`.

## See also

Other constructors:
[`gee_feature()`](https://cidree.github.io/gee4r/reference/gee_feature.md),
[`gee_feature_collection()`](https://cidree.github.io/gee4r/reference/gee_feature_collection.md),
[`gee_geometry()`](https://cidree.github.io/gee4r/reference/gee_geometry.md),
[`gee_image()`](https://cidree.github.io/gee4r/reference/gee_image.md),
[`gee_image_collection()`](https://cidree.github.io/gee4r/reference/gee_image_collection.md),
[`gee_primitives`](https://cidree.github.io/gee4r/reference/gee_primitives.md)

## Examples

``` r
gee_geometry_point(c(-3.7, 40.4))
#> <gee Geometry>
#> GeometryConstructors.Point(coordinates = [-3.7, 40.4])
gee_geometry_rectangle(c(-4, 40, -3, 41))
#> <gee Geometry>
#> GeometryConstructors.Polygon(coordinates = [[[-4, 41], [-4, 40], [-3, 40],
#>   [-3, 41]]], evenOdd = true)
gee_geometry_polygon(rbind(c(0, 0), c(1, 0), c(1, 1), c(0, 0)))
#> <gee Geometry>
#> GeometryConstructors.Polygon(coordinates = [[[0, 0], [1, 0], [1, 1], [0,
#>   0]]], evenOdd = true)
```
