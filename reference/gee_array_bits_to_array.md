# Converts the bits of an integer to an Array

Converts the bits of an integer to an Array. The array has as many
elements as the position of the highest set bit, or a single 0 for a
value of 0.

## Usage

``` r
gee_array_bits_to_array(input)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- input:

  (`Number`) The integer to transform.

## Value

A lazy Earth Engine object of type `Array`.

## Details

Calls the Earth Engine algorithm `Array.bitsToArray`.
