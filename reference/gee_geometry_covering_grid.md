# Returns a collection of features that cover this geometry, where each feature is a rectangle in t...

Returns a collection of features that cover this geometry, where each
feature is a rectangle in the grid defined by the given projection.

## Usage

``` r
gee_geometry_covering_grid(geometry, proj, scale = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- geometry:

  (`Geometry`) The result is the grid cells that intersect with this
  region.

- proj:

  (`Projection`) The projection in which to construct the grid. A
  feature is generated for each grid cell that intersects 'geometry',
  where cell corners are at integer-valued positions in the projection.
  If the projection is scaled in meters, the points will be on a grid of
  that size at the point of true scale.

- scale:

  (`Float`) Overrides the scale of the projection, if provided. May be
  required if the projection isn't already scaled. Optional.

## Value

A lazy Earth Engine object of type `FeatureCollection`.

## Details

Calls the Earth Engine algorithm `Geometry.coveringGrid`.
