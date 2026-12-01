# Returns the feature with the geometry replaced by the specified geometry

Returns the feature with the geometry replaced by the specified
geometry.

## Usage

``` r
gee_feature_set_geometry(feature, geometry = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- feature:

  (`Element`) The feature on which to set the geometry.

- geometry:

  (`Geometry`) The geometry to set. Optional.

## Value

A lazy Earth Engine object of type `Element`.

## Details

Calls the Earth Engine algorithm `Feature.setGeometry`.
