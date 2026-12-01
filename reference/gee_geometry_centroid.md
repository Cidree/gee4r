# Returns a point at the center of the highest-dimension components of the geometry

Returns a point at the center of the highest-dimension components of the
geometry. Lower-dimensional components are ignored, so the centroid of a
geometry containing two polygons, three lines and a point is equivalent
to the centroid of a geometry containing just the two polygons.

## Usage

``` r
gee_geometry_centroid(geometry, max_error = NULL, proj = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- geometry:

  (`Geometry`) Calculates the centroid of this geometry.

- max_error:

  (`ErrorMargin`) The maximum amount of error tolerated when performing
  any necessary reprojection. Optional.

- proj:

  (`Projection`) If specified, the result will be in this projection.
  Otherwise it will be in EPSG:4326. Optional.

## Value

A lazy Earth Engine object of type `Geometry`.

## Details

Calls the Earth Engine algorithm `Geometry.centroid`.
