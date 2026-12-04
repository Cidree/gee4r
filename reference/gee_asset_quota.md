# Asset quota of the current project

Asset quota of the current project

## Usage

``` r
gee_asset_quota(root = NULL)
```

## Arguments

- root:

  Optional root folder (`"projects/my-project/assets"` or `"users/me"`).
  By default, the assets of the current project.

## Value

A data frame with the `usage` and `limit` of the number of assets and of
their total size in bytes, and the used fraction.

## See also

Other assets:
[`gee_asset_acl()`](https://cidree.github.io/gee4r/reference/gee_asset_acl.md),
[`gee_asset_copy()`](https://cidree.github.io/gee4r/reference/gee_asset_copy.md),
[`gee_asset_create_folder()`](https://cidree.github.io/gee4r/reference/gee_asset_create_folder.md),
[`gee_asset_delete()`](https://cidree.github.io/gee4r/reference/gee_asset_delete.md),
[`gee_asset_info()`](https://cidree.github.io/gee4r/reference/gee_asset_info.md),
[`gee_asset_list()`](https://cidree.github.io/gee4r/reference/gee_asset_list.md),
[`gee_asset_set_properties()`](https://cidree.github.io/gee4r/reference/gee_asset_set_properties.md)

## Examples

``` r
if (FALSE) { # gee_is_initialized()
gee_asset_quota()
}
```
