# Finds zero-crossings on each band of an image

Finds zero-crossings on each band of an image.

## Usage

``` r
gee_image_zero_crossing(image)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The image from which to compute zero
  crossings.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.zeroCrossing`.
