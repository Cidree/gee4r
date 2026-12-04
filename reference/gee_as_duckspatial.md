# Download features as a duckspatial lazy table

Like
[`gee_as_sf()`](https://cidree.github.io/gee4r/reference/gee_as_sf.md),
but opens the downloaded features with
[`duckspatial::ddbs_open_dataset()`](https://cidree.github.io/duckspatial/reference/ddbs_open_dataset.html)
and returns a lazy `duckspatial_df`, ready for fast spatial operations
on large data.

## Usage

``` r
gee_as_duckspatial(x, max_features = Inf, page_size = 1000, quiet = NULL)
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

A lazy `duckspatial_df` in longitude/latitude (EPSG:4326).

## See also

Other download:
[`gee_as_sf()`](https://cidree.github.io/gee4r/reference/gee_as_sf.md),
[`gee_as_terra()`](https://cidree.github.io/gee4r/reference/gee_as_terra.md),
[`gee_extract()`](https://cidree.github.io/gee4r/reference/gee_extract.md),
[`gee_get_info()`](https://cidree.github.io/gee4r/reference/gee_get_info.md),
[`gee_view_info()`](https://cidree.github.io/gee4r/reference/gee_view_info.md)

## Examples

``` r
if (FALSE) { # gee_is_initialized() && rlang::is_installed("duckspatial")
countries <- gee_feature_collection("USDOS/LSIB_SIMPLE/2017") |>
  gee_as_duckspatial()
}
```
