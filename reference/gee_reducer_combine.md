# Creates a Reducer that runs two reducers in parallel

Creates a Reducer that runs two reducers in parallel. The combined
reducer's outputs will be those of reducer1 followed by those of
reducer2, where the output names of reducer2 are prefixed with the given
string.\<p\>If sharedInputs is true, the reducers must have the same
number of inputs, and the combined reducer's will match them; if it is
false, the inputs of the combined reducer will be those of reducer1
followed by those of reducer2.

## Usage

``` r
gee_reducer_combine(
  reducer1,
  reducer2,
  output_prefix = NULL,
  shared_inputs = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- reducer1:

  (`Reducer`) The first reducer.

- reducer2:

  (`Reducer`) The second reducer.

- output_prefix:

  (`String`) Prefix for reducer2's output names. Optional. Server
  default: `""`.

- shared_inputs:

  (`Boolean`) Whether the reducers share inputs. Optional. Server
  default: `false`.

## Value

A lazy Earth Engine object of type `Reducer`.

## Details

Calls the Earth Engine algorithm `Reducer.combine`.
