# Filter a collection by location

Keeps the elements whose footprint intersects `geometry`. Equivalent to
`filterBounds()` in the JavaScript and Python clients.

## Usage

``` r
gee_collection_filter_bounds(x, geometry)
```

## Arguments

- x:

  An `ImageCollection` or `FeatureCollection`.

- geometry:

  A geometry: an Earth Engine `Geometry`, `Feature` or
  `FeatureCollection`, or any spatial object accepted by
  [`gee_geometry()`](https://cidree.github.io/gee4r/reference/gee_geometry.md)
  (sf, bbox, `SpatExtent`, ...).

## Value

A lazy collection of the same type as `x`.

## See also

Other collection helpers:
[`gee_collection_filter_date()`](https://cidree.github.io/gee4r/reference/gee_collection_filter_date.md),
[`gee_collection_first()`](https://cidree.github.io/gee4r/reference/gee_collection_first.md),
[`gee_collection_iterate()`](https://cidree.github.io/gee4r/reference/gee_collection_iterate.md),
[`gee_collection_map()`](https://cidree.github.io/gee4r/reference/gee_collection_map.md),
[`gee_collection_sort()`](https://cidree.github.io/gee4r/reference/gee_collection_sort.md),
[`gee_feature_collection_select()`](https://cidree.github.io/gee4r/reference/gee_feature_collection_select.md),
[`gee_image_collection_select()`](https://cidree.github.io/gee4r/reference/gee_image_collection_select.md)

## Examples

``` r
gee_image_collection("COPERNICUS/S2_SR_HARMONIZED") |>
  gee_collection_filter_bounds(gee_geometry_point(c(-3.7, 40.4)))
#> <gee ImageCollection>
#> Collection.filter(collection = ImageCollection.load(id =
#>   "COPERNICUS/S2_SR_HARMONIZED"), filter = Filter.intersects(leftField =
#>   ".all", rightValue = Feature(geometry =
#>   ...
```
