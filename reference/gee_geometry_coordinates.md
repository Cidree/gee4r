# Returns a GeoJSON-style list of the geometry's coordinates

Returns a GeoJSON-style list of the geometry's coordinates.

## Usage

``` r
gee_geometry_coordinates(geometry)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- geometry:

  (`Geometry`)

## Value

A lazy Earth Engine object of type `List`.

## Details

Calls the Earth Engine algorithm `Geometry.coordinates`.
