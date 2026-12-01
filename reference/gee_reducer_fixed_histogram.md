# Creates a reducer that will compute a histogram of the inputs using a fixed number of fixed width...

Creates a reducer that will compute a histogram of the inputs using a
fixed number of fixed width bins. Values outside of the \[min, max)
range are ignored. The output is a Nx2 array of bucket lower edges and
counts (or cumulative counts) and is suitable for use per-pixel.

## Usage

``` r
gee_reducer_fixed_histogram(min, max, steps, cumulative = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- min:

  (`Float`) The lower (inclusive) bound of the first bucket.

- max:

  (`Float`) The upper (exclusive) bound of the last bucket.

- steps:

  (`Integer`) The number of buckets to use.

- cumulative:

  (`Boolean`) When true, generates a cumulative histogram. Optional.
  Server default: `false`.

## Value

A lazy Earth Engine object of type `Reducer`.

## Details

Calls the Earth Engine algorithm `Reducer.fixedHistogram`.
