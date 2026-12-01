# Returns a Reducer that computes the (weighted) circular standard deviation of its inputs, which a...

Returns a Reducer that computes the (weighted) circular standard
deviation of its inputs, which are expected to be in radians, using the
sqrt(-2 \* ln(R)) formula. Where applicable, the output name is
"circularStdDev".

## Usage

``` r
gee_reducer_circular_stddev()
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Value

A lazy Earth Engine object of type `Reducer`.

## Details

Calls the Earth Engine algorithm `Reducer.circularStddev`.
