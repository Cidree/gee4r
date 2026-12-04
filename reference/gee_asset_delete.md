# Delete Earth Engine assets

Deletes an asset. Folders and image collections that are not empty are
deleted with all their contents only with `recursive = TRUE`.

## Usage

``` r
gee_asset_delete(id, recursive = FALSE, quiet = NULL)
```

## Arguments

- id:

  Asset id (see
  [`gee_asset_list()`](https://cidree.github.io/gee4r/reference/gee_asset_list.md)).

- recursive:

  Logical. Delete the contents of folders and image collections too?

- quiet:

  Logical. Suppress progress messages? Defaults to the `gee4r.quiet`
  option.

## Value

The names of the deleted assets, invisibly.

## Details

Deleted assets cannot be recovered.

## See also

Other assets:
[`gee_asset_acl()`](https://cidree.github.io/gee4r/reference/gee_asset_acl.md),
[`gee_asset_copy()`](https://cidree.github.io/gee4r/reference/gee_asset_copy.md),
[`gee_asset_create_folder()`](https://cidree.github.io/gee4r/reference/gee_asset_create_folder.md),
[`gee_asset_info()`](https://cidree.github.io/gee4r/reference/gee_asset_info.md),
[`gee_asset_list()`](https://cidree.github.io/gee4r/reference/gee_asset_list.md),
[`gee_asset_quota()`](https://cidree.github.io/gee4r/reference/gee_asset_quota.md),
[`gee_asset_set_properties()`](https://cidree.github.io/gee4r/reference/gee_asset_set_properties.md)

## Examples

``` r
if (FALSE) { # gee_is_initialized()
gee_asset_delete("results/2024", recursive = TRUE)
}
```
