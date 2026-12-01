# Calculates the number of one-bits in the 64-bit two's complement binary representation of the input

Calculates the number of one-bits in the 64-bit two's complement binary
representation of the input.

## Usage

``` r
gee_number_bit_count(input)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- input:

  (`Number`) The input value.

## Value

A lazy Earth Engine object of type `Number`.

## Details

Calls the Earth Engine algorithm `Number.bitCount`.
