# Returns the feature with the geometry replaced by the convex hull of the original geometry

Returns the feature with the geometry replaced by the convex hull of the
original geometry. The convex hull of a single point is the point
itself, the convex hull of collinear points is a line, and the convex
hull of everything else is a polygon. Note that a degenerate polygon
with all vertices on the same line will result in a line segment.

## Usage

``` r
gee_feature_convex_hull(feature, max_error = NULL, proj = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- feature:

  (`Element`) The feature containing the geometry whose hull is being
  calculated.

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

Calls the Earth Engine algorithm `Feature.convexHull`.
