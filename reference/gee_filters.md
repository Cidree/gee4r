# Build filters on properties

Shortcuts to compare a property with a value: `gee_filter_eq()` (equal),
`gee_filter_neq()` (not equal), `gee_filter_lt()` (less than),
`gee_filter_lte()` (less than or equal), `gee_filter_gt()` (greater
than), `gee_filter_gte()` (greater than or equal), and
`gee_filter_in_list()` (value in a list). Use them with
[`gee_collection_filter()`](https://cidree.github.io/gee4r/reference/gee_collection_filter.md).

## Usage

``` r
gee_filter_eq(name, value)

gee_filter_neq(name, value)

gee_filter_lt(name, value)

gee_filter_lte(name, value)

gee_filter_gt(name, value)

gee_filter_gte(name, value)

gee_filter_in_list(name, value)
```

## Arguments

- name:

  Property name.

- value:

  Value to compare with (for `gee_filter_in_list()`, a vector or list of
  values).

## Value

A lazy Earth Engine `Filter`.

## See also

Other filters:
[`gee_filter_and()`](https://cidree.github.io/gee4r/reference/gee_filter_and.md),
[`gee_filter_bounds()`](https://cidree.github.io/gee4r/reference/gee_filter_bounds.md),
[`gee_filter_date()`](https://cidree.github.io/gee4r/reference/gee_filter_date.md)

## Examples

``` r
gee_feature_collection("USDOS/LSIB_SIMPLE/2017") |>
  gee_collection_filter(gee_filter_eq("country_na", "Spain"))
#> <gee FeatureCollection>
#> Collection.filter(collection = Collection.loadTable(tableId =
#>   "USDOS/LSIB_SIMPLE/2017"), filter = Filter.equals(leftField = "country_na",
#>   rightValue = "Spain"))
```
