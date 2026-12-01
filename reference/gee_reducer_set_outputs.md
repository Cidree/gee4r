# Returns a Reducer with the same inputs as the given Reducer, but with outputs renamed and/or removed

Returns a Reducer with the same inputs as the given Reducer, but with
outputs renamed and/or removed.

## Usage

``` r
gee_reducer_set_outputs(reducer, outputs)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- reducer:

  (`Reducer`)

- outputs:

  (`List<String>`) The new output names; any output whose name is null
  or empty will be dropped.

## Value

A lazy Earth Engine object of type `Reducer`.

## Details

Calls the Earth Engine algorithm `Reducer.setOutputs`.
