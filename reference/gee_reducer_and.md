# Returns a Reducer that returns 1 if all of its inputs are non-zero, 0 otherwise

Returns a Reducer that returns 1 if all of its inputs are non-zero, 0
otherwise. Where applicable, the output name is "all".

## Usage

``` r
gee_reducer_and()
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Value

A lazy Earth Engine object of type `Reducer`.

## Details

Calls the Earth Engine algorithm `Reducer.and`.

**Deprecated**. Use Reducer.allNonZero().
