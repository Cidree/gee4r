# Updates an image's mask at all positions where the existing mask is not zero

Updates an image's mask at all positions where the existing mask is not
zero. The output image retains the metadata and footprint of the input
image.

## Usage

``` r
gee_image_update_mask(image, mask)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) Input image.

- mask:

  (`Image<unknown bands>`) New mask for the image, as a floating-point
  value in the range \[0, 1\] (invalid = 0, valid = 1). If this image
  has a single band, it is used for all bands in the input image;
  otherwise, must have the same number of bands as the input image.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.updateMask`.
