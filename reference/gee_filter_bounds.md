# Filter by location

Keeps elements whose footprint intersects a geometry.

## Usage

``` r
gee_filter_bounds(geometry, max_error = NULL)
```

## Arguments

- geometry:

  A geometry: an Earth Engine `Geometry`, `Feature` or
  `FeatureCollection`, or any spatial object accepted by
  [`gee_geometry()`](https://cidree.github.io/gee4r/reference/gee_geometry.md)
  (sf, bbox, `SpatExtent`, ...).

- max_error:

  Optional error margin, in meters.

## Value

A lazy Earth Engine `Filter`.

## See also

Other filters:
[`gee_filter_and()`](https://cidree.github.io/gee4r/reference/gee_filter_and.md),
[`gee_filter_date()`](https://cidree.github.io/gee4r/reference/gee_filter_date.md),
[`gee_filters`](https://cidree.github.io/gee4r/reference/gee_filters.md)

## Examples

``` r
gee_filter_bounds(c(-4, 40, -3, 41))
#> <gee Filter>
#> Filter.intersects(leftField = ".all", rightValue = Feature(geometry =
#>   GeometryConstructors.Polygon(coordinates = [[[..., ...], [..., ...], [...,
#>   ...], [..., ...]]], geodesic = false)))
```
