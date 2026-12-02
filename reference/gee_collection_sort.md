# Sort a collection by a property

Equivalent to [`sort()`](https://rdrr.io/r/base/sort.html) in the
JavaScript and Python clients.

## Usage

``` r
gee_collection_sort(x, property, ascending = NULL)
```

## Arguments

- x:

  An `ImageCollection` or `FeatureCollection`.

- property:

  Name of the property to sort by.

- ascending:

  Logical. Sort in ascending order? Defaults to `TRUE` on the server.

## Value

A lazy collection of the same type as `x`.

## See also

Other collection helpers:
[`gee_collection_filter_bounds()`](https://cidree.github.io/gee4r/reference/gee_collection_filter_bounds.md),
[`gee_collection_filter_date()`](https://cidree.github.io/gee4r/reference/gee_collection_filter_date.md),
[`gee_collection_first()`](https://cidree.github.io/gee4r/reference/gee_collection_first.md),
[`gee_collection_iterate()`](https://cidree.github.io/gee4r/reference/gee_collection_iterate.md),
[`gee_collection_map()`](https://cidree.github.io/gee4r/reference/gee_collection_map.md),
[`gee_feature_collection_select()`](https://cidree.github.io/gee4r/reference/gee_feature_collection_select.md),
[`gee_image_collection_select()`](https://cidree.github.io/gee4r/reference/gee_image_collection_select.md)

## Examples

``` r
gee_image_collection("COPERNICUS/S2_SR_HARMONIZED") |>
  gee_collection_sort("CLOUDY_PIXEL_PERCENTAGE")
#> <gee ImageCollection>
#> Collection.limit(collection = ImageCollection.load(id =
#>   "COPERNICUS/S2_SR_HARMONIZED"), key = "CLOUDY_PIXEL_PERCENTAGE")
```
