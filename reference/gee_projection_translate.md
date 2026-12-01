# Returns the projection translated by the given amount in each axis

Returns the projection translated by the given amount in each axis.

## Usage

``` r
gee_projection_translate(projection, x, y)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- projection:

  (`Projection`)

- x:

  (`Float`) The amount to translate by in the x axis.

- y:

  (`Float`) The amount to translate by in the y axis.

## Value

A lazy Earth Engine object of type `Projection`.

## Details

Calls the Earth Engine algorithm `Projection.translate`.
