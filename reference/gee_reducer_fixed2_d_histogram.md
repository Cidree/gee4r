# Creates a reducer that will compute a 2D histogram of the inputs using a fixed number of fixed-wi...

Creates a reducer that will compute a 2D histogram of the inputs using a
fixed number of fixed-width bins. Values outside of the \[min, max)
range on either axis are ignored. The output is a 2D array of counts,
and 2 1-D arrays of bucket lower edges for the xAxis and the yAxis. This
reducer is suitable for use per-pixel, however it is always unweighted.
The maximum count for any bucket is 2^31 - 1.

## Usage

``` r
gee_reducer_fixed2_d_histogram(x_min, x_max, x_steps, y_min, y_max, y_steps)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- x_min:

  (`Float`) The lower (inclusive) bound of the first bucket on the X
  axis.

- x_max:

  (`Float`) The upper (exclusive) bound of the last bucket on the X
  axis.

- x_steps:

  (`Integer`) The number of buckets to use on the X axis.

- y_min:

  (`Float`) The lower (inclusive) bound of the first bucket on the Y
  axis.

- y_max:

  (`Float`) The upper (exclusive) bound of the last bucket on the Y
  axis.

- y_steps:

  (`Integer`) The number of buckets to use on the Y axis.

## Value

A lazy Earth Engine object of type `Reducer`.

## Details

Calls the Earth Engine algorithm `Reducer.fixed2DHistogram`.
