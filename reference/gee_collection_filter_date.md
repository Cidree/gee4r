# Filter a collection by date

Keeps the elements whose `system:time_start` property is in
`[start, end)`. Equivalent to `filterDate()` in the JavaScript and
Python clients.

## Usage

``` r
gee_collection_filter_date(x, start, end = NULL)
```

## Arguments

- x:

  An `ImageCollection` or `FeatureCollection`.

- start:

  Start date (inclusive): a string such as `"2024-06-01"`, a `Date`, a
  `POSIXct`, milliseconds since the epoch, or an Earth Engine `Date`.

- end:

  Optional end date (exclusive). If missing, a 1-millisecond range
  starting at `start` is used.

## Value

A lazy collection of the same type as `x`.

## See also

Other collection helpers:
[`gee_collection_filter_bounds()`](https://cidree.github.io/gee4r/reference/gee_collection_filter_bounds.md),
[`gee_collection_first()`](https://cidree.github.io/gee4r/reference/gee_collection_first.md),
[`gee_collection_iterate()`](https://cidree.github.io/gee4r/reference/gee_collection_iterate.md),
[`gee_collection_map()`](https://cidree.github.io/gee4r/reference/gee_collection_map.md),
[`gee_collection_sort()`](https://cidree.github.io/gee4r/reference/gee_collection_sort.md),
[`gee_feature_collection_select()`](https://cidree.github.io/gee4r/reference/gee_feature_collection_select.md),
[`gee_image_collection_select()`](https://cidree.github.io/gee4r/reference/gee_image_collection_select.md)

## Examples

``` r
gee_image_collection("COPERNICUS/S2_SR_HARMONIZED") |>
  gee_collection_filter_date("2024-06-01", "2024-07-01")
#> <gee ImageCollection>
#> Collection.filter(collection = ImageCollection.load(id =
#>   "COPERNICUS/S2_SR_HARMONIZED"), filter =
#>   Filter.dateRangeContains(rightField = "system:time_start", leftValue =
#>   ...
```
