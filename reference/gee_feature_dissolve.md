# Returns a feature containing the union of the geometry of a feature

Returns a feature containing the union of the geometry of a feature.
This leaves single geometries untouched, and unions multi geometries.

## Usage

``` r
gee_feature_dissolve(feature, max_error = NULL, proj = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- feature:

  (`Element`) The feature the geometry of which is being unioned.

- max_error:

  (`ErrorMargin`) The maximum amount of error tolerated when performing
  any necessary reprojection. Optional.

- proj:

  (`Projection`) If specified, the union will be performed in this
  projection. Otherwise it will be performed in a spherical coordinate
  system. Optional.

## Value

A lazy Earth Engine object of type `Element`.

## Details

Calls the Earth Engine algorithm `Feature.dissolve`.
