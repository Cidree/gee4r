# Returns a WKT representation of the transform of this Projection

Returns a WKT representation of the transform of this Projection. This
is the transform that converts from projected coordinates to the base
coordinate system.

## Usage

``` r
gee_projection_transform(projection)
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

Calls the Earth Engine algorithm `Projection.transform`.
