# Calculates the bitwise NOT of the input, in the smallest signed integer type that can hold the input

Calculates the bitwise NOT of the input, in the smallest signed integer
type that can hold the input.

## Usage

``` r
gee_image_bitwise_not(value)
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

Calls the Earth Engine algorithm `Image.bitwiseNot`.
