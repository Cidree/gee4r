# First element of a collection

First element of a collection

## Usage

``` r
gee_collection_first(x)
```

## Arguments

- x:

  An `ImageCollection` or `FeatureCollection`.

## Value

A lazy `Image` (for image collections), `Feature` (for feature
collections) or `Element`.

## See also

Other collection helpers:
[`gee_collection_filter_bounds()`](https://cidree.github.io/gee4r/reference/gee_collection_filter_bounds.md),
[`gee_collection_filter_date()`](https://cidree.github.io/gee4r/reference/gee_collection_filter_date.md),
[`gee_collection_iterate()`](https://cidree.github.io/gee4r/reference/gee_collection_iterate.md),
[`gee_collection_map()`](https://cidree.github.io/gee4r/reference/gee_collection_map.md),
[`gee_collection_sort()`](https://cidree.github.io/gee4r/reference/gee_collection_sort.md),
[`gee_feature_collection_select()`](https://cidree.github.io/gee4r/reference/gee_feature_collection_select.md),
[`gee_image_collection_select()`](https://cidree.github.io/gee4r/reference/gee_image_collection_select.md)

## Examples

``` r
gee_image_collection("COPERNICUS/S2_SR_HARMONIZED") |>
  gee_collection_first()
#> <gee Image>
#> Collection.first(collection = ImageCollection.load(id =
#>   "COPERNICUS/S2_SR_HARMONIZED"))
```
