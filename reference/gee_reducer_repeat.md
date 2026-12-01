# Creates a Reducer by combining the specified number of copies of the given reducer

Creates a Reducer by combining the specified number of copies of the
given reducer. Output names are the same as the given reducer, but each
is a list of the corresponding output from each of the reducers.

## Usage

``` r
gee_reducer_repeat(reducer, count)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- reducer:

  (`Reducer`)

- count:

  (`Integer`) The number of copies of the reducer to combine.

## Value

A lazy Earth Engine object of type `Reducer`.

## Details

Calls the Earth Engine algorithm `Reducer.repeat`.
