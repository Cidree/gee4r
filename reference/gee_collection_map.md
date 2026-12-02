# Apply a function to each element of a collection

The function is written in R but runs on the Earth Engine servers: it is
called once, with a placeholder element, to record the operations it
applies. It must therefore only use Earth Engine operations on its
argument (no
[`gee_get_info()`](https://cidree.github.io/gee4r/reference/gee_get_info.md),
no R control flow depending on server values).

## Usage

``` r
gee_collection_map(x, fn, drop_nulls = NULL)
```

## Arguments

- x:

  An `ImageCollection` or `FeatureCollection`.

- fn:

  A function of one argument (an `Image` for image collections, a
  `Feature` for feature collections) returning an Earth Engine object.

- drop_nulls:

  Logical. Drop the elements for which `fn` returns null?

## Value

A lazy collection of the same type as `x`.

## See also

Other collection helpers:
[`gee_collection_filter_bounds()`](https://cidree.github.io/gee4r/reference/gee_collection_filter_bounds.md),
[`gee_collection_filter_date()`](https://cidree.github.io/gee4r/reference/gee_collection_filter_date.md),
[`gee_collection_first()`](https://cidree.github.io/gee4r/reference/gee_collection_first.md),
[`gee_collection_iterate()`](https://cidree.github.io/gee4r/reference/gee_collection_iterate.md),
[`gee_collection_sort()`](https://cidree.github.io/gee4r/reference/gee_collection_sort.md),
[`gee_feature_collection_select()`](https://cidree.github.io/gee4r/reference/gee_feature_collection_select.md),
[`gee_image_collection_select()`](https://cidree.github.io/gee4r/reference/gee_image_collection_select.md)

## Examples

``` r
gee_image_collection("COPERNICUS/S2_SR_HARMONIZED") |>
  gee_collection_map(\(img) img$normalizedDifference(c("B8", "B4")))
#> <gee ImageCollection>
#> Collection.map(collection = ImageCollection.load(id =
#>   "COPERNICUS/S2_SR_HARMONIZED"), baseAlgorithm = function(_MAPPING_VAR_0_0)
#>   Image.normalizedDifference(input = _MAPPING_VAR_0_0, bandNames = ["B8",
#>   ...
```
