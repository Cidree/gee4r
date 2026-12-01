# On an element-wise basis, calculates the bitwise NOT of the input, in the smallest signed integer...

On an element-wise basis, calculates the bitwise NOT of the input, in
the smallest signed integer type that can hold the input.

## Usage

``` r
gee_array_bitwise_not(input)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- input:

  (`Array`) The input array.

## Value

A lazy Earth Engine object of type `Array`.

## Details

Calls the Earth Engine algorithm `Array.bitwiseNot`.
