# Create asset folders and image collections

Create asset folders and image collections

## Usage

``` r
gee_asset_create_folder(id, parents = FALSE)

gee_asset_create_collection(id, properties = NULL, parents = FALSE)
```

## Arguments

- id:

  Asset id of the new folder or collection (see
  [`gee_asset_list()`](https://cidree.github.io/gee4r/reference/gee_asset_list.md)).

- parents:

  Logical. Create missing parent folders too?

- properties:

  Optional named list of properties of the collection.

## Value

The full asset name, invisibly.

## See also

Other assets:
[`gee_asset_acl()`](https://cidree.github.io/gee4r/reference/gee_asset_acl.md),
[`gee_asset_copy()`](https://cidree.github.io/gee4r/reference/gee_asset_copy.md),
[`gee_asset_delete()`](https://cidree.github.io/gee4r/reference/gee_asset_delete.md),
[`gee_asset_info()`](https://cidree.github.io/gee4r/reference/gee_asset_info.md),
[`gee_asset_list()`](https://cidree.github.io/gee4r/reference/gee_asset_list.md),
[`gee_asset_quota()`](https://cidree.github.io/gee4r/reference/gee_asset_quota.md),
[`gee_asset_set_properties()`](https://cidree.github.io/gee4r/reference/gee_asset_set_properties.md)

## Examples

``` r
if (FALSE) { # gee_is_initialized()
gee_asset_create_folder("results/2024", parents = TRUE)
gee_asset_create_collection("results/2024/ndvi", properties = list(source = "Sentinel-2"))
}
```
