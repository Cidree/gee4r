# Returns the convex hull of the given geometry

Returns the convex hull of the given geometry. The convex hull of a
single point is the point itself, the convex hull of collinear points is
a line, and the convex hull of everything else is a polygon. Note that a
degenerate polygon with all vertices on the same line will result in a
line segment.

## Usage

``` r
gee_geometry_convex_hull(geometry, max_error = NULL, proj = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- geometry:

  (`Geometry`) Calculates the convex hull of this geometry.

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

Calls the Earth Engine algorithm `Geometry.convexHull`.
