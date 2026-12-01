# Creates a reducer that reduces some number of 1-D arrays of the same length N to a covariance mat...

Creates a reducer that reduces some number of 1-D arrays of the same
length N to a covariance matrix of shape NxN. WARNING: this reducer
requires that the data has been mean centered.

## Usage

``` r
gee_reducer_centered_covariance()
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Value

A lazy Earth Engine object of type `Reducer`.

## Details

Calls the Earth Engine algorithm `Reducer.centeredCovariance`.
