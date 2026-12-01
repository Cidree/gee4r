# Creates a reducer that computes the Kendall's Tau-b rank correlation

Creates a reducer that computes the Kendall's Tau-b rank correlation. A
positive tau value indicates an increasing trend; negative value
indicates a decreasing trend. See
https://commons.apache.org/proper/commons-math/javadocs/api-3.6.1/org/apache/commons/math3/stat/correlation/KendallsCorrelation.html
for details.

## Usage

``` r
gee_reducer_kendalls_correlation(num_inputs = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- num_inputs:

  (`Integer`) The number of inputs to expect (1 or 2). If 1 is
  specified, automatically generates sequence numbers for the x value
  (meaning there can be no ties). Optional. Server default: `1`.

## Value

A lazy Earth Engine object of type `Reducer`.

## Details

Calls the Earth Engine algorithm `Reducer.kendallsCorrelation`.
