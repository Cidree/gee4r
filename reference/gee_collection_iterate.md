# Iterate a function over a collection

Applies `fn(element, previous)` to each element of the collection, where
`previous` is the value returned by the previous call (or `first` on the
first call), and returns the last value.

## Usage

``` r
gee_collection_iterate(x, fn, first)
```

## Arguments

- x:

  An `ImageCollection` or `FeatureCollection`.

- fn:

  A function of two arguments (the current element and the previous
  result).

- first:

  Initial value.

## Value

A lazy Earth Engine object (cast it, e.g. with
[`gee_number()`](https://cidree.github.io/gee4r/reference/gee_primitives.md)
or
[`gee_list()`](https://cidree.github.io/gee4r/reference/gee_primitives.md),
to use its methods).

## See also

Other collection helpers:
[`gee_collection_filter_bounds()`](https://cidree.github.io/gee4r/reference/gee_collection_filter_bounds.md),
[`gee_collection_filter_date()`](https://cidree.github.io/gee4r/reference/gee_collection_filter_date.md),
[`gee_collection_first()`](https://cidree.github.io/gee4r/reference/gee_collection_first.md),
[`gee_collection_map()`](https://cidree.github.io/gee4r/reference/gee_collection_map.md),
[`gee_collection_sort()`](https://cidree.github.io/gee4r/reference/gee_collection_sort.md),
[`gee_feature_collection_select()`](https://cidree.github.io/gee4r/reference/gee_feature_collection_select.md),
[`gee_image_collection_select()`](https://cidree.github.io/gee4r/reference/gee_image_collection_select.md)

## Examples

``` r
gee_image_collection("COPERNICUS/S2_SR_HARMONIZED") |>
  gee_collection_limit(3) |>
  gee_collection_iterate(\(img, prev) gee_list(prev)$add(img$date()), list())
#> <gee ComputedObject>
#> Collection.iterate(collection = Collection.limit(collection =
#>   ImageCollection.load(id = "COPERNICUS/S2_SR_HARMONIZED"), limit = 3),
#>   function = function(_MAPPING_VAR_0_0, _MAPPING_VAR_0_1) List.add(list =
#>   ...
```
