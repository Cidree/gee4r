# Returns a Reducer that returns 1 if any of its inputs are non-zero, 0 otherwise

Returns a Reducer that returns 1 if any of its inputs are non-zero, 0
otherwise. Where applicable, the output name is "any".

## Usage

``` r
gee_reducer_or()
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Value

A lazy Earth Engine object of type `Reducer`.

## Details

Calls the Earth Engine algorithm `Reducer.or`.

**Deprecated**. Use Reducer.anyNonZero().
