# Returns a Reducer that computes the number of distinct inputs, ignoring nulls

Returns a Reducer that computes the number of distinct inputs, ignoring
nulls. Where applicable, the output name is "count".

## Usage

``` r
gee_reducer_count_distinct_non_null()
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Value

A lazy Earth Engine object of type `Reducer`.

## Details

Calls the Earth Engine algorithm `Reducer.countDistinctNonNull`.
