# Creates a two-input reducer that computes the Sen's slope estimator

Creates a two-input reducer that computes the Sen's slope estimator. The
inputs are expected to be x data followed by y data. It returns two
double values; the estimated slope and the offset.

## Usage

``` r
gee_reducer_sens_slope()
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Value

A lazy Earth Engine object of type `Reducer`.

## Details

Calls the Earth Engine algorithm `Reducer.sensSlope`.
