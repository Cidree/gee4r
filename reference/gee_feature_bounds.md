# Returns a feature containing the bounding box of the geometry of a given feature

Returns a feature containing the bounding box of the geometry of a given
feature.

## Usage

``` r
gee_feature_bounds(feature, max_error = NULL, proj = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- feature:

  (`Element`) The feature the bound of which is being calculated.

- max_error:

  (`ErrorMargin`) The maximum amount of error tolerated when performing
  any necessary reprojection. Optional.

- proj:

  (`Projection`) If specified, the result will be in this projection.
  Otherwise it will be in EPSG:4326. Optional.

## Value

A lazy Earth Engine object of type `Feature`.

## Details

Calls the Earth Engine algorithm `Feature.bounds`.
