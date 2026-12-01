# Returns a 1-D ee.Array containing the length of each dimension of the given ee.Array

Returns a 1-D ee.Array containing the length of each dimension of the
given ee.Array.

## Usage

``` r
gee_array_length(array)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- array:

  (`Array`) The array from which to extract the axis lengths.

## Value

A lazy Earth Engine object of type `Array`.

## Details

Calls the Earth Engine algorithm `Array.length`.
