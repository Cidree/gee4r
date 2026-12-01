# Returns the union of the geometry

Returns the union of the geometry. This leaves single geometries
untouched, and unions multi geometries.

## Usage

``` r
gee_geometry_dissolve(geometry, max_error = NULL, proj = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- geometry:

  (`Geometry`) The geometry to union.

- max_error:

  (`ErrorMargin`) The maximum amount of error tolerated when performing
  any necessary reprojection. Optional.

- proj:

  (`Projection`) If specified, the union will be performed in this
  projection. Otherwise it will be performed in a spherical coordinate
  system. Optional.

## Value

A lazy Earth Engine object of type `Geometry`.

## Details

Calls the Earth Engine algorithm `Geometry.dissolve`.
