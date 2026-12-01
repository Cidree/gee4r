# Computes the distance to the nearest non-zero pixel in each band, using the specified distance ke...

Computes the distance to the nearest non-zero pixel in each band, using
the specified distance kernel.

## Usage

``` r
gee_image_distance(image, kernel = NULL, skip_masked = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The input image.

- kernel:

  (`Kernel`) The distance kernel. One of chebyshev, euclidean, or
  manhattan. Optional.

- skip_masked:

  (`Boolean`) Mask output pixels if the corresponding input pixel is
  masked. Optional. Server default: `true`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.distance`.
