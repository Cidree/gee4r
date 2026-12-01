# Clamps the values in all bands of an image to all lie within the specified range

Clamps the values in all bands of an image to all lie within the
specified range.

## Usage

``` r
gee_image_clamp(input, low, high)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- input:

  (`Image<unknown bands>`) The image to clamp.

- low:

  (`Float`) The minimum allowed value in the range.

- high:

  (`Float`) The maximum allowed value in the range.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.clamp`.
