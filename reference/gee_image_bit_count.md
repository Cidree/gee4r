# Calculates the number of one-bits in the 64-bit two's complement binary representation of the input

Calculates the number of one-bits in the 64-bit two's complement binary
representation of the input.

## Usage

``` r
gee_image_bit_count(value)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- value:

  (`Image<unknown bands>`) The image to which the operation is applied.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.bitCount`.
