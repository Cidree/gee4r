# Turns the bits of an integer into a 1-D array

Turns the bits of an integer into a 1-D array. The array has a length up
to the highest 'on' bit in the input.

## Usage

``` r
gee_image_bits_to_array_image(input)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- input:

  (`Image<unknown bands>`) Input image.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.bitsToArrayImage`.
