# Create an Earth Engine feature collection

Create an Earth Engine feature collection

## Usage

``` r
gee_feature_collection(x, geometry_column = NULL)
```

## Arguments

- x:

  One of:

  - a string: the id of a table asset, e.g. `"USDOS/LSIB_SIMPLE/2017"`;

  - an `sf` object (or `duckspatial_df`): one feature per row, with the
    attributes as properties. The data are sent inside the request, so
    this is meant for small data (up to a few thousand simple features);

  - a list of features (or values accepted by
    [`gee_feature()`](https://cidree.github.io/gee4r/reference/gee_feature.md));

  - a geometry or a feature: a collection of one feature;

  - an Earth Engine object: cast to `FeatureCollection`.

- geometry_column:

  Optional name of the geometry column, only used when loading a table
  asset with several geometry columns.

## Value

A lazy Earth Engine `FeatureCollection`.

## See also

Other constructors:
[`gee_feature()`](https://cidree.github.io/gee4r/reference/gee_feature.md),
[`gee_geometry()`](https://cidree.github.io/gee4r/reference/gee_geometry.md),
[`gee_geometry_constructors`](https://cidree.github.io/gee4r/reference/gee_geometry_constructors.md),
[`gee_image()`](https://cidree.github.io/gee4r/reference/gee_image.md),
[`gee_image_collection()`](https://cidree.github.io/gee4r/reference/gee_image_collection.md),
[`gee_primitives`](https://cidree.github.io/gee4r/reference/gee_primitives.md)

## Examples

``` r
countries <- gee_feature_collection("USDOS/LSIB_SIMPLE/2017")
countries
#> <gee FeatureCollection>
#> Collection.loadTable(tableId = "USDOS/LSIB_SIMPLE/2017")
```
