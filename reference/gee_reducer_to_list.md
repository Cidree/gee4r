# Creates a reducer that collects its inputs into a list, optionally grouped into tuples

Creates a reducer that collects its inputs into a list, optionally
grouped into tuples.

## Usage

``` r
gee_reducer_to_list(tuple_size = NULL, num_optional = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- tuple_size:

  (`Integer`) The size of each output tuple, or null for no grouping.
  Also determines the number of inputs (null tupleSize has 1 input).
  Optional.

- num_optional:

  (`Integer`) The last numOptional inputs will be considered optional;
  the other inputs must be non-null or the input tuple will be dropped.
  Optional. Server default: `0`.

## Value

A lazy Earth Engine object of type `Reducer`.

## Details

Calls the Earth Engine algorithm `Reducer.toList`.
