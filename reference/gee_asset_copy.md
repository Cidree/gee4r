# Copy, move and rename Earth Engine assets

`gee_asset_copy()` copies an asset and `gee_asset_move()` moves
(renames) it. Folders and image collections are copied or moved with
their contents only with `recursive = TRUE`.

## Usage

``` r
gee_asset_copy(from, to, overwrite = FALSE, recursive = FALSE, quiet = NULL)

gee_asset_move(from, to, recursive = FALSE, quiet = NULL)
```

## Arguments

- from:

  Asset id of the source (see
  [`gee_asset_list()`](https://cidree.github.io/gee4r/reference/gee_asset_list.md)).

- to:

  Asset id of the destination.

- overwrite:

  Logical. Replace an existing destination?

- recursive:

  Logical. Copy or move the contents of folders and image collections?

- quiet:

  Logical. Suppress progress messages? Defaults to the `gee4r.quiet`
  option.

## Value

The full name of the destination, invisibly.

## See also

Other assets:
[`gee_asset_acl()`](https://cidree.github.io/gee4r/reference/gee_asset_acl.md),
[`gee_asset_create_folder()`](https://cidree.github.io/gee4r/reference/gee_asset_create_folder.md),
[`gee_asset_delete()`](https://cidree.github.io/gee4r/reference/gee_asset_delete.md),
[`gee_asset_info()`](https://cidree.github.io/gee4r/reference/gee_asset_info.md),
[`gee_asset_list()`](https://cidree.github.io/gee4r/reference/gee_asset_list.md),
[`gee_asset_quota()`](https://cidree.github.io/gee4r/reference/gee_asset_quota.md),
[`gee_asset_set_properties()`](https://cidree.github.io/gee4r/reference/gee_asset_set_properties.md)

## Examples

``` r
if (FALSE) { # gee_is_initialized()
gee_asset_copy("results/ndvi", "backup/ndvi")
gee_asset_move("results/2024", "archive/2024", recursive = TRUE)
}
```
