# Creates a Reducer by combining a copy of the given reducer for each output name in the given list

Creates a Reducer by combining a copy of the given reducer for each
output name in the given list. If the reducer has a single output, the
output names are used as-is; otherwise they are prefixed to the original
output names.

## Usage

``` r
gee_reducer_for_each(reducer, output_names)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- reducer:

  (`Reducer`)

- output_names:

  (`List<String>`)

## Value

A lazy Earth Engine object of type `Reducer`.

## Details

Calls the Earth Engine algorithm `Reducer.forEach`.
