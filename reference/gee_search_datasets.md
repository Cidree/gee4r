# Search the Earth Engine dataset catalog

Searches the Earth Engine public data catalog and, optionally, the
community catalog by keywords, like `geemap.search_ee_data()`. It does
not need
[`gee_initialize()`](https://cidree.github.io/gee4r/reference/gee_initialize.md).

## Usage

``` r
gee_search_datasets(
  pattern = NULL,
  source = c("official", "community", "all"),
  type = NULL,
  regex = FALSE,
  refresh = FALSE
)
```

## Arguments

- pattern:

  Character vector of search terms, or `NULL` to return the whole
  catalog. A dataset matches when every term is found
  (case-insensitively) in its ID, title, tags or provider.

- source:

  Catalog to search: `"official"` (the Earth Engine data catalog),
  `"community"` (the awesome-gee-community-datasets catalog) or `"all"`.

- type:

  Character vector of dataset types to keep, such as `"image"`,
  `"image_collection"` or `"table"`. `NULL` keeps all of them.

- regex:

  Logical. Treat `pattern` as regular expressions instead of fixed
  strings?

- refresh:

  Logical. Download the catalog again even if it is cached?

## Value

A data frame with the columns `id`, `title`, `type`, `provider`,
`start_date`, `end_date`, `tags`, `url` (documentation page) and
`source`. Datasets whose ID or title match come first.

## Details

The catalogs are the lists maintained by Samapriya Roy
(<https://github.com/samapriya/Earth-Engine-Datasets-List> and
<https://github.com/samapriya/awesome-gee-community-datasets>), which
geemap also uses. They are updated regularly but are not maintained by
Google. They are downloaded once and cached for 7 days in
`tools::R_user_dir("gee4r", "cache")`.

## See also

Other catalog:
[`gee_dataset_vis()`](https://cidree.github.io/gee4r/reference/gee_dataset_vis.md)

## Examples

``` r
if (FALSE) { # interactive()
gee_search_datasets(c("sentinel-2", "level-2a"))
gee_search_datasets("elevation", type = "image")
gee_search_datasets("canopy height", source = "all")
}
```
