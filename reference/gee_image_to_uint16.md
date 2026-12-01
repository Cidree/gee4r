# Casts the input value to an unsigned 16-bit integer

Casts the input value to an unsigned 16-bit integer.

## Usage

``` r
gee_image_to_uint16(value)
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

Calls the Earth Engine algorithm `Image.toUint16`.
