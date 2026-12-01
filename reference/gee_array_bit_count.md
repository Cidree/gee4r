# On an element-wise basis, calculates the number of one-bits in the 64-bit two's complement binary...

On an element-wise basis, calculates the number of one-bits in the
64-bit two's complement binary representation of the input.

## Usage

``` r
gee_array_bit_count(input)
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

Calls the Earth Engine algorithm `Array.bitCount`.
