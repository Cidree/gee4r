# Returns true if the geometry edges, if any, are geodesics along a spherical model of the earth; i...

Returns true if the geometry edges, if any, are geodesics along a
spherical model of the earth; if false, any edges are straight lines in
the projection.

## Usage

``` r
gee_geometry_edges_are_geodesics(geometry)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- geometry:

  (`Geometry`)

## Value

A lazy Earth Engine object of type `Boolean`.

## Details

Calls the Earth Engine algorithm `Geometry.edgesAreGeodesics`.
