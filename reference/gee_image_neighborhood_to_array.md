# Turns the neighborhood of each pixel in a scalar image into a 2D array

Turns the neighborhood of each pixel in a scalar image into a 2D array.
Axes 0 and 1 of the output array correspond to Y and X axes of the
image, respectively. The output image will have as many bands as the
input; each output band has the same mask as the corresponding input
band. The footprint and metadata of the input image are preserved.

## Usage

``` r
gee_image_neighborhood_to_array(image, kernel, default_value = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The image to get pixels from; must be
  scalar-valued.

- kernel:

  (`Kernel`) The kernel specifying the shape of the neighborhood. Only
  fixed, square and rectangle kernels are supported. Weights are
  ignored; only the shape of the kernel is used.

- default_value:

  (`Float`) The value to use in the output arrays to replace the invalid
  (masked) pixels of the input. If the band type is integral, the
  fractional part of this value is discarded; in all cases, the value is
  clamped to the value range of the band. Optional. Server default: `0`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.neighborhoodToArray`.
