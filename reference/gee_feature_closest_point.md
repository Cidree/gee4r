# Returns the point on the right input that is nearest to the left input

Returns the point on the right input that is nearest to the left input.
If either input is empty, null is returned. If both inputs are
unbounded, an arbitrary point is returned. If one input is unbounded, an
arbitrary point in the bounded input is returned.

## Usage

``` r
gee_feature_closest_point(left, right, max_error = NULL, proj = NULL)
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

- max_error:

  (`ErrorMargin`) The maximum amount of error tolerated when performing
  any necessary reprojection. Optional.

- proj:

  (`Projection`) The projection in which to perform the operation. If
  not specified, the operation will be performed in a spherical
  coordinate system, and linear distances will be in meters on the
  sphere. Optional.

## Value

A lazy Earth Engine object of type `Object`.

## Details

Calls the Earth Engine algorithm `Feature.closestPoint`.
