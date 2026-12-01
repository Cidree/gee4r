# Returns a Reducer with the same inputs and outputs as the given Reducer, but with no weighted inputs

Returns a Reducer with the same inputs and outputs as the given Reducer,
but with no weighted inputs.

## Usage

``` r
gee_reducer_unweighted(reducer)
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

Calls the Earth Engine algorithm `Reducer.unweighted`.
