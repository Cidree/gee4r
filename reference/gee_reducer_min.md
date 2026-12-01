# Creates a reducer that outputs the minimum value of its (first) input

Creates a reducer that outputs the minimum value of its (first) input.
If numInputs is greater than one, also outputs the corresponding values
of the additional inputs.

## Usage

``` r
gee_reducer_min(num_inputs = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- num_inputs:

  (`Integer`) The number of inputs. Optional. Server default: `1`.

## Value

A lazy Earth Engine object of type `Reducer`.

## Details

Calls the Earth Engine algorithm `Reducer.min`.
