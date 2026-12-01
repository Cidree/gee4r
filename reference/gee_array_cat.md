# Concatenates multiple arrays into a single array along the given axis

Concatenates multiple arrays into a single array along the given axis.
Each array must have the same dimensionality and the same length on all
axes except the concatenation axis.

## Usage

``` r
gee_array_cat(arrays, axis = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- arrays:

  (`List<Array>`) Arrays to concatenate.

- axis:

  (`Integer`) Axis to concatenate along. Optional. Server default: `0`.

## Value

A lazy Earth Engine object of type `Array`.

## Details

Calls the Earth Engine algorithm `Array.cat`.
