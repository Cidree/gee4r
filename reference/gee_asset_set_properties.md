# Set the properties and dates of an Earth Engine asset

Adds or changes the properties named in `properties`, and deletes those
set to `NULL`. Other properties are kept.

## Usage

``` r
gee_asset_set_properties(
  id,
  properties = list(),
  start_time = NULL,
  end_time = NULL
)
```

## Arguments

- id:

  Asset id (see
  [`gee_asset_list()`](https://cidree.github.io/gee4r/reference/gee_asset_list.md)).

- properties:

  Named list of properties (numbers or strings). Use `NULL` values to
  delete properties, e.g. `list(old = NULL)`.

- start_time, end_time:

  Optional start and end times of the asset (as `system:time_start` and
  `system:time_end`): `Date`, `POSIXct` or a string such as
  `"2024-06-01"`.

## Value

The asset id, invisibly.

## See also

Other assets:
[`gee_asset_acl()`](https://cidree.github.io/gee4r/reference/gee_asset_acl.md),
[`gee_asset_copy()`](https://cidree.github.io/gee4r/reference/gee_asset_copy.md),
[`gee_asset_create_folder()`](https://cidree.github.io/gee4r/reference/gee_asset_create_folder.md),
[`gee_asset_delete()`](https://cidree.github.io/gee4r/reference/gee_asset_delete.md),
[`gee_asset_info()`](https://cidree.github.io/gee4r/reference/gee_asset_info.md),
[`gee_asset_list()`](https://cidree.github.io/gee4r/reference/gee_asset_list.md),
[`gee_asset_quota()`](https://cidree.github.io/gee4r/reference/gee_asset_quota.md)

## Examples

``` r
if (FALSE) { # gee_is_initialized()
gee_asset_set_properties(
  "results/ndvi_2024",
  list(sensor = "Sentinel-2", version = 2, draft = NULL),
  start_time = "2024-06-01",
  end_time = "2024-09-01"
)
}
```
