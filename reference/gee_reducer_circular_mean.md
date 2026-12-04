# Returns a Reducer that computes the (weighted) circular mean of its inputs, which are expected to...

Returns a Reducer that computes the (weighted) circular mean of its
inputs, which are expected to be in radians. Output will be in the range
(-pi to pi). Where applicable, the output name is "circularMean".

## Usage

``` r
gee_reducer_circular_mean()
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Value

A lazy Earth Engine object of type `Reducer`.

## Details

Calls the Earth Engine algorithm `Reducer.circularMean`.
