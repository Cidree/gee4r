# Returns a Reducer that computes the (weighted) circular variance of its inputs, which are expecte...

Returns a Reducer that computes the (weighted) circular variance of its
inputs, which are expected to be in radians. Where applicable, the
output name is "circularVariance".

## Usage

``` r
gee_reducer_circular_variance()
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Value

A lazy Earth Engine object of type `Reducer`.

## Details

Calls the Earth Engine algorithm `Reducer.circularVariance`.
