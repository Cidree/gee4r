# Returns the projection scaled such that its units have the given scale in linear meters, as measu...

Returns the projection scaled such that its units have the given scale
in linear meters, as measured at the point of true scale.

## Usage

``` r
gee_projection_at_scale(projection, meters)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- projection:

  (`Projection`)

- meters:

  (`Float`) The scale in linear meters.

## Value

A lazy Earth Engine object of type `Projection`.

## Details

Calls the Earth Engine algorithm `Projection.atScale`.
