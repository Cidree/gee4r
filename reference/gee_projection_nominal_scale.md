# Returns the linear scale in meters of the units of this projection, as measured at the point of t...

Returns the linear scale in meters of the units of this projection, as
measured at the point of true scale.

## Usage

``` r
gee_projection_nominal_scale(proj)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- proj:

  (`Projection`)

## Value

A lazy Earth Engine object of type `Float`.

## Details

Calls the Earth Engine algorithm `Projection.nominalScale`.
