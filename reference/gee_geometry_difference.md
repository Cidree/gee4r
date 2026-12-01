# Returns the result of subtracting the 'right' geometry from the 'left' geometry

Returns the result of subtracting the 'right' geometry from the 'left'
geometry.

## Usage

``` r
gee_geometry_difference(left, right, max_error = NULL, proj = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- left:

  (`Geometry`) The geometry used as the left operand of the operation.

- right:

  (`Geometry`) The geometry used as the right operand of the operation.

- max_error:

  (`ErrorMargin`) The maximum amount of error tolerated when performing
  any necessary reprojection. Optional.

- proj:

  (`Projection`) The projection in which to perform the operation. If
  not specified, the operation will be performed in a spherical
  coordinate system, and linear distances will be in meters on the
  sphere. Optional.

## Value

A lazy Earth Engine object of type `Geometry`.

## Details

Calls the Earth Engine algorithm `Geometry.difference`.
