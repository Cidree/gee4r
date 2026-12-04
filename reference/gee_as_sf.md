# Download features as an sf object

Computes a `FeatureCollection` (or a `Feature` or `Geometry`) on the
Earth Engine servers and downloads its features, page by page, as an sf
object in longitude/latitude (EPSG:4326).

## Usage

``` r
gee_as_sf(x, max_features = Inf, page_size = 1000, quiet = NULL)
```

## Arguments

- x:

  An Earth Engine `FeatureCollection`, `Feature` or `Geometry`.

- max_features:

  Maximum number of features to download (`Inf` for all).

- page_size:

  Number of features per request (at most 1000).

- quiet:

  Logical. Suppress messages?

## Value

An sf object.

## Details

Downloads go through the interactive API, which suits up to a few
hundred thousand simple features; very large tables should be exported
instead.

## See also

Other download:
[`gee_as_duckspatial()`](https://cidree.github.io/gee4r/reference/gee_as_duckspatial.md),
[`gee_as_terra()`](https://cidree.github.io/gee4r/reference/gee_as_terra.md),
[`gee_extract()`](https://cidree.github.io/gee4r/reference/gee_extract.md),
[`gee_get_info()`](https://cidree.github.io/gee4r/reference/gee_get_info.md),
[`gee_view_info()`](https://cidree.github.io/gee4r/reference/gee_view_info.md)

## Examples

``` r
if (FALSE) { # gee_is_initialized()
spain <- gee_feature_collection("USDOS/LSIB_SIMPLE/2017") |>
  gee_collection_filter(gee_filter_eq("country_na", "Spain")) |>
  gee_as_sf()
}
```
