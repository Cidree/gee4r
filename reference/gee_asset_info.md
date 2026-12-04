# Metadata of an Earth Engine asset

`gee_asset_info()` returns the metadata of an asset (type, properties,
bands, dates, size, ...), printed as a tree like
[`gee_get_info()`](https://cidree.github.io/gee4r/reference/gee_get_info.md).
`gee_asset_exists()` checks whether an asset exists.

## Usage

``` r
gee_asset_info(id)

gee_asset_exists(id)
```

## Arguments

- id:

  Asset id (see
  [`gee_asset_list()`](https://cidree.github.io/gee4r/reference/gee_asset_list.md)).
  Datasets of the public catalog are under
  `"projects/earthengine-public/assets/"`.

## Value

`gee_asset_info()`: a list with class `gee_info`. `gee_asset_exists()`:
`TRUE` or `FALSE`.

## See also

Other assets:
[`gee_asset_acl()`](https://cidree.github.io/gee4r/reference/gee_asset_acl.md),
[`gee_asset_copy()`](https://cidree.github.io/gee4r/reference/gee_asset_copy.md),
[`gee_asset_create_folder()`](https://cidree.github.io/gee4r/reference/gee_asset_create_folder.md),
[`gee_asset_delete()`](https://cidree.github.io/gee4r/reference/gee_asset_delete.md),
[`gee_asset_list()`](https://cidree.github.io/gee4r/reference/gee_asset_list.md),
[`gee_asset_quota()`](https://cidree.github.io/gee4r/reference/gee_asset_quota.md),
[`gee_asset_set_properties()`](https://cidree.github.io/gee4r/reference/gee_asset_set_properties.md)

## Examples

``` r
if (FALSE) { # gee_is_initialized()
gee_asset_info("projects/earthengine-public/assets/USGS/SRTMGL1_003")
gee_asset_exists("my_folder/my_image")
}
```
