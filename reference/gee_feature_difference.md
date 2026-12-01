# Returns a feature with the properties of the 'left' feature, and the geometry that results from s...

Returns a feature with the properties of the 'left' feature, and the
geometry that results from subtracting the 'right' geometry from the
'left' geometry.

## Usage

``` r
gee_feature_difference(left, right, max_error = NULL, proj = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- left:

  (`Element`) The feature containing the geometry used as the left
  operand of the operation. The properties of the result will be copied
  from this object.

- right:

  (`Element`) The feature containing the geometry used as the right
  operand of the operation. The properties of this object are ignored.

- max_error:

  (`ErrorMargin`) The maximum amount of error tolerated when performing
  any necessary reprojection. Optional.

- proj:

  (`Projection`) The projection in which to perform the operation. If
  not specified, the operation will be performed in a spherical
  coordinate system, and linear distances will be in meters on the
  sphere. Optional.

## Value

A lazy Earth Engine object of type `Feature`.

## Details

Calls the Earth Engine algorithm `Feature.difference`.
