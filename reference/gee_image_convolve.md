# Convolves each band of an image with the given kernel

Convolves each band of an image with the given kernel.

## Usage

``` r
gee_image_convolve(image, kernel)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The image to convolve.

- kernel:

  (`Kernel`) The kernel to convolve with.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.convolve`.
