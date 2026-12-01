# Updates an image's mask at all positions where the existing mask is not zero using the value of t...

Updates an image's mask at all positions where the existing mask is not
zero using the value of the image as the new mask value. The output
image retains the metadata and footprint of the input image.

## Usage

``` r
gee_image_self_mask(image)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The image to mask with itself.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.selfMask`.
