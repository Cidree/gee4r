# Returns the bounding rectangle of the geometry

Returns the bounding rectangle of the geometry.

## Usage

``` r
gee_geometry_bounds(geometry, max_error = NULL, proj = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- geometry:

  (`Geometry`) Return the bounding box of this geometry.

- max_error:

  (`ErrorMargin`) The maximum amount of error tolerated when performing
  any necessary reprojection. Optional.

- proj:

  (`Projection`) If specified, the result will be in this projection.
  Otherwise it will be in EPSG:4326. Optional.

## Value

A lazy Earth Engine object of type `Geometry`.

## Details

Calls the Earth Engine algorithm `Geometry.bounds`.
