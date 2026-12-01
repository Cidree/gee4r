# Replaces mask and value of the input image with the mask and value of another image at all positi...

Replaces mask and value of the input image with the mask and value of
another image at all positions where the input mask is zero. \<p\>The
output image retains the metadata of the input image. By default, the
output image also retains the footprint of the input, but setting
sameFootprint to false allows extending the footprint.

## Usage

``` r
gee_image_unmask(input, value = NULL, same_footprint = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- input:

  (`Image<unknown bands>`) Input image.

- value:

  (`Image<unknown bands>`) New value and mask for the masked pixels of
  the input image. If not specified, defaults to constant zero image
  which is valid everywhere. Optional.

- same_footprint:

  (`Boolean`) If true (or unspecified), the output retains the footprint
  of the input image. If false, the footprint of the output is the union
  of the input footprint with the footprint of the value image.
  Optional. Server default: `true`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.unmask`.
