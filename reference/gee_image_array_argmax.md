# Computes the positional indices of the maximum value in image of array values

Computes the positional indices of the maximum value in image of array
values. If there are multiple occurrences of the maximum, the indices
reflect the first.

## Usage

``` r
gee_image_array_argmax(image)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The input image.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.arrayArgmax`.
