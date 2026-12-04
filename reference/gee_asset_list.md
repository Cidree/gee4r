# List Earth Engine assets

Lists the assets in a folder or image collection, as a data frame. Asset
ids can be full names (`"projects/my-project/assets/folder/image"`),
legacy ids (`"users/me/image"`) or ids relative to the assets of the
current project (`"folder/image"`).

## Usage

``` r
gee_asset_list(
  parent = NULL,
  recursive = FALSE,
  type = NULL,
  filter = NULL,
  size = FALSE,
  n = Inf
)
```

## Arguments

- parent:

  Folder or image collection to list. By default, the root folder of the
  current project.

- recursive:

  Logical. Also list the contents of subfolders? Image collections are
  listed only when `type` includes `"Image"`.

- type:

  Optional character vector: keep only these asset types (`"Folder"`,
  `"Image"`, `"ImageCollection"`, `"Table"`, `"Classifier"`,
  `"FeatureView"`).

- filter:

  Optional filter applied by Earth Engine to the images of a collection,
  e.g. `'properties.cloud < 10 AND startTime >= "2024-01-01T00:00:00Z"'`
  (see <https://google.aip.dev/160>).

- size:

  Logical. Fetch the size of every asset? This needs one request per
  asset.

- n:

  Maximum number of assets to return.

## Value

A data frame with columns `id`, `type`, `updated`, `start_time`,
`end_time` and `size_bytes` (`NA` unless `size = TRUE`; folders and
collections have no size of their own).

## See also

Other assets:
[`gee_asset_acl()`](https://cidree.github.io/gee4r/reference/gee_asset_acl.md),
[`gee_asset_copy()`](https://cidree.github.io/gee4r/reference/gee_asset_copy.md),
[`gee_asset_create_folder()`](https://cidree.github.io/gee4r/reference/gee_asset_create_folder.md),
[`gee_asset_delete()`](https://cidree.github.io/gee4r/reference/gee_asset_delete.md),
[`gee_asset_info()`](https://cidree.github.io/gee4r/reference/gee_asset_info.md),
[`gee_asset_quota()`](https://cidree.github.io/gee4r/reference/gee_asset_quota.md),
[`gee_asset_set_properties()`](https://cidree.github.io/gee4r/reference/gee_asset_set_properties.md)

## Examples

``` r
if (FALSE) { # gee_is_initialized()
gee_asset_list()
gee_asset_list("my_folder", recursive = TRUE, size = TRUE)
}
```
