# Returns the area of the feature's default geometry

Returns the area of the feature's default geometry. Area of points and
line strings is 0 and the area of multi geometries is the sum of the
areas of their components (intersecting areas are counted multiple
times).

## Usage

``` r
gee_feature_area(feature, max_error = NULL, proj = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- feature:

  (`Element`) The feature from which the geometry is taken.

- max_error:

  (`ErrorMargin`) The maximum amount of error tolerated when performing
  any necessary reprojection. Optional.

- proj:

  (`Projection`) If specified, the result will be in the units of the
  coordinate system of this projection. Otherwise it will be in square
  meters. Optional.

## Value

A lazy Earth Engine object of type `Float`.

## Details

Calls the Earth Engine algorithm `Feature.area`.
