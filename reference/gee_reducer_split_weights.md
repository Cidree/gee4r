# Returns a Reducer with the same outputs as the given Reducer, but with each weighted input replac...

Returns a Reducer with the same outputs as the given Reducer, but with
each weighted input replaced by two unweighted inputs.

## Usage

``` r
gee_reducer_split_weights(reducer)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- reducer:

  (`Reducer`)

## Value

A lazy Earth Engine object of type `Reducer`.

## Details

Calls the Earth Engine algorithm `Reducer.splitWeights`.
