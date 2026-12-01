# Returns the GeoJSON type of the geometry

Returns the GeoJSON type of the geometry.

## Usage

``` r
gee_geometry_type(geometry)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- geometry:

  (`Geometry`)

## Value

A lazy Earth Engine object of type `String`.

## Details

Calls the Earth Engine algorithm `Geometry.type`.
