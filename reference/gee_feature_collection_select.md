# Select properties of the features of a collection

Keeps (and optionally renames) the properties of each feature, as
`select()` does on feature collections in the JavaScript and Python
clients.

## Usage

``` r
gee_feature_collection_select(
  x,
  ...,
  new_properties = NULL,
  retain_geometry = TRUE
)
```

## Arguments

- x:

  A `FeatureCollection`.

- ...:

  Property selectors (names or regular expressions), either as separate
  arguments (`"a", "b"`) or as one vector (`c("a", "b")`). As in the
  JavaScript and Python clients, two vectors are interpreted as
  selectors and new names.

- new_properties:

  Optional new names for the selected properties.

- retain_geometry:

  Logical. Keep the geometries? With `FALSE`, the features have no
  geometry.

## Value

A lazy `FeatureCollection`.

## See also

Other collection helpers:
[`gee_collection_filter_bounds()`](https://cidree.github.io/gee4r/reference/gee_collection_filter_bounds.md),
[`gee_collection_filter_date()`](https://cidree.github.io/gee4r/reference/gee_collection_filter_date.md),
[`gee_collection_first()`](https://cidree.github.io/gee4r/reference/gee_collection_first.md),
[`gee_collection_iterate()`](https://cidree.github.io/gee4r/reference/gee_collection_iterate.md),
[`gee_collection_map()`](https://cidree.github.io/gee4r/reference/gee_collection_map.md),
[`gee_collection_sort()`](https://cidree.github.io/gee4r/reference/gee_collection_sort.md),
[`gee_image_collection_select()`](https://cidree.github.io/gee4r/reference/gee_image_collection_select.md)

## Examples

``` r
countries <- gee_feature_collection("USDOS/LSIB_SIMPLE/2017")
gee_feature_collection_select(countries, "country_na", "wld_rgn")
#> <gee FeatureCollection>
#> Collection.map(collection = Collection.loadTable(tableId =
#>   "USDOS/LSIB_SIMPLE/2017"), baseAlgorithm = function(_MAPPING_VAR_0_0)
#>   Feature.select(input = _MAPPING_VAR_0_0, propertySelectors = ["country_na",
#>   ...
gee_feature_collection_select(countries, "country_na", new_properties = "name")
#> <gee FeatureCollection>
#> Collection.map(collection = Collection.loadTable(tableId =
#>   "USDOS/LSIB_SIMPLE/2017"), baseAlgorithm = function(_MAPPING_VAR_0_0)
#>   Feature.select(input = _MAPPING_VAR_0_0, propertySelectors =
#>   ...
```
