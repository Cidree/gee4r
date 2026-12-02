# Select bands of the images of a collection

Select bands of the images of a collection

## Usage

``` r
gee_image_collection_select(x, ..., new_names = NULL)
```

## Arguments

- x:

  An `ImageCollection`.

- ...:

  Band selectors (names, regular expressions or 0-based indices), given
  as separate arguments or as one vector.

- new_names:

  Optional new band names.

## Value

A lazy `ImageCollection`.

## See also

Other collection helpers:
[`gee_collection_filter_bounds()`](https://cidree.github.io/gee4r/reference/gee_collection_filter_bounds.md),
[`gee_collection_filter_date()`](https://cidree.github.io/gee4r/reference/gee_collection_filter_date.md),
[`gee_collection_first()`](https://cidree.github.io/gee4r/reference/gee_collection_first.md),
[`gee_collection_iterate()`](https://cidree.github.io/gee4r/reference/gee_collection_iterate.md),
[`gee_collection_map()`](https://cidree.github.io/gee4r/reference/gee_collection_map.md),
[`gee_collection_sort()`](https://cidree.github.io/gee4r/reference/gee_collection_sort.md),
[`gee_feature_collection_select()`](https://cidree.github.io/gee4r/reference/gee_feature_collection_select.md)

## Examples

``` r
gee_image_collection("COPERNICUS/S2_SR_HARMONIZED") |>
  gee_image_collection_select("B4", "B3", "B2")
#> <gee ImageCollection>
#> Collection.map(collection = ImageCollection.load(id =
#>   "COPERNICUS/S2_SR_HARMONIZED"), baseAlgorithm = function(_MAPPING_VAR_0_0)
#>   Image.select(input = _MAPPING_VAR_0_0, bandSelectors = ["B4", "B3", "B2"]))
```
