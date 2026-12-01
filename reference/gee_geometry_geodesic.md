# If false, edges are straight in the projection

If false, edges are straight in the projection. If true, edges are
curved to follow the shortest path on the surface of the Earth.

## Usage

``` r
gee_geometry_geodesic(geometry)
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

Calls the Earth Engine algorithm `Geometry.geodesic`.
