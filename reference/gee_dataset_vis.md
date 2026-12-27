# Recommended visualization of a dataset

Returns the visualization parameters that Google recommends for an image
or image collection of the Earth Engine public data catalog, ready for
the `vis` argument of
[`gee_map()`](https://cidree.github.io/gee4r/reference/gee_map.md) and
[`gee_add_layer()`](https://cidree.github.io/gee4r/reference/gee_add_layer.md).
It does not need
[`gee_initialize()`](https://cidree.github.io/gee4r/reference/gee_initialize.md).

## Usage

``` r
gee_dataset_vis(id, style = NULL)
```

## Arguments

- id:

  Dataset ID, e.g. `"USGS/SRTMGL1_003"` (see
  [`gee_search_datasets()`](https://cidree.github.io/gee4r/reference/gee_search_datasets.md)).
  Community datasets are not included.

- style:

  Name of the style, for datasets with several of them. By default, the
  first one, with a message that lists the others.

## Value

A named list of visualization parameters.

## Details

The styles come from the catalog metadata published by Google
(<https://storage.googleapis.com/earthengine-stac/catalog/catalog.json>).
They apply to the original bands and values of the dataset, so they may
not suit computed images.

Datasets with classes, such as `"ESA/WorldCover/v200"`, return
`classes`: a data frame with the value, color and label of each class.
Long descriptions are shortened to their first part. Datasets with more
than 256 classes, or without class colors, keep the style of the
catalog.

## See also

Other catalog:
[`gee_search_datasets()`](https://cidree.github.io/gee4r/reference/gee_search_datasets.md)

## Examples

``` r
if (FALSE) { # interactive()
gee_dataset_vis("USGS/SRTMGL1_003")
gee_dataset_vis("ECMWF/ERA5/DAILY", style = "Daily mean surface pressure")

# Classes, to draw the map and its legend
gee_dataset_vis("ESA/WorldCover/v200")$classes

# Change some of the parameters
vis <- gee_dataset_vis("MODIS/061/MOD13Q1")
modifyList(vis, list(max = 9000))
}
```
