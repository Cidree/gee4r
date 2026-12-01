# Returns a WKT representation of the base coordinate system of this Projection

Returns a WKT representation of the base coordinate system of this
Projection.

## Usage

``` r
gee_projection_wkt(projection)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- projection:

  (`Projection`)

## Value

A lazy Earth Engine object of type `String`.

## Details

Calls the Earth Engine algorithm `Projection.wkt`.
