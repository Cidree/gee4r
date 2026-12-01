# Creates a reducer that computes the geometric median across a set of inputs

Creates a reducer that computes the geometric median across a set of
inputs.

## Usage

``` r
gee_reducer_geometric_median(num_x, eta = NULL, initial_step_size = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- num_x:

  (`Integer`) The number of input dimensions.

- eta:

  (`Float`) The minimum improvement in the solution used as a stopping
  criteria for the solver. Optional. Server default: `0.001`.

- initial_step_size:

  (`Float`) The initial step size used in the solver. Optional. Server
  default: `10`.

## Value

A lazy Earth Engine object of type `Reducer`.

## Details

Calls the Earth Engine algorithm `Reducer.geometricMedian`.
