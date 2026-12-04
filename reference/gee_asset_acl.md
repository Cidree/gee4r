# Who can read and write an Earth Engine asset

`gee_asset_acl()` returns the access control list of an asset, and
`gee_asset_set_acl()` changes it. Members are given as `"user:email"`,
`"group:email"`, `"serviceAccount:email"` or `"domain:name"`; a bare
email is taken as a user.

## Usage

``` r
gee_asset_acl(id)

gee_asset_set_acl(
  id,
  readers = NULL,
  writers = NULL,
  all_users_can_read = NULL
)
```

## Arguments

- id:

  Asset id (see
  [`gee_asset_list()`](https://cidree.github.io/gee4r/reference/gee_asset_list.md)).

- readers, writers:

  Optional character vectors of members that can read or write the
  asset. They replace the current readers or writers; use `character(0)`
  to remove them all. Owners are not changed.

- all_users_can_read:

  Optional logical. Can anyone read the asset (public)?

## Value

`gee_asset_acl()`: a list with `owners`, `writers`, `readers` (character
vectors) and `all_users_can_read`. `gee_asset_set_acl()`: the new list,
invisibly.

## Details

Assets in Cloud projects are also shared through the IAM roles of the
project, which these functions do not show or change.

## See also

Other assets:
[`gee_asset_copy()`](https://cidree.github.io/gee4r/reference/gee_asset_copy.md),
[`gee_asset_create_folder()`](https://cidree.github.io/gee4r/reference/gee_asset_create_folder.md),
[`gee_asset_delete()`](https://cidree.github.io/gee4r/reference/gee_asset_delete.md),
[`gee_asset_info()`](https://cidree.github.io/gee4r/reference/gee_asset_info.md),
[`gee_asset_list()`](https://cidree.github.io/gee4r/reference/gee_asset_list.md),
[`gee_asset_quota()`](https://cidree.github.io/gee4r/reference/gee_asset_quota.md),
[`gee_asset_set_properties()`](https://cidree.github.io/gee4r/reference/gee_asset_set_properties.md)

## Examples

``` r
if (FALSE) { # gee_is_initialized()
gee_asset_acl("results/ndvi_2024")
gee_asset_set_acl("results/ndvi_2024", readers = "colleague@example.com")
}
```
