# Returns true if and only if the geometries of two features are within a specified distance

Returns true if and only if the geometries of two features are within a
specified distance.

## Usage

``` r
gee_feature_within_distance(
  left,
  right,
  distance,
  max_error = NULL,
  proj = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- left:

  (`Element`) The feature containing the geometry used as the left
  operand of the operation.

- right:

  (`Element`) The feature containing the geometry used as the right
  operand of the operation.

- distance:

  (`Float`) The distance threshold. If a projection is specified, the
  distance is in units of that projected coordinate system, otherwise it
  is in meters.

- max_error:

  (`ErrorMargin`) The maximum amount of error tolerated when performing
  any necessary reprojection. Optional.

- proj:

  (`Projection`) The projection in which to perform the operation. If
  not specified, the operation will be performed in a spherical
  coordinate system, and linear distances will be in meters on the
  sphere. Optional.

## Value

A lazy Earth Engine object of type `Boolean`.

## Details

Calls the Earth Engine algorithm `Feature.withinDistance`.
