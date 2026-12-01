# Gets or sets an image's mask

Gets or sets an image's mask. The output image retains the metadata and
footprint of the input image. Pixels where the mask changes from zero to
another value will be filled with zeros, or the values closest to zero
within the range of the pixel type. \<p\>Note: the version that sets a
mask will be deprecated. To set a mask from an image on previously
unmasked pixels, use Image.updateMask. To unmask previously masked
pixels, use Image.unmask.

## Usage

``` r
gee_image_mask(image, mask = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The input image.

- mask:

  (`Image<unknown bands>`) The mask image. If specified, the input image
  is copied to the output but given the mask by the values of this
  image. If this is a single band, it is used for all bands in the input
  image. If not specified, returns an image created from the mask of the
  input image, scaled to the range \[0:1\] (invalid = 0, valid = 1.0).
  Optional.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.mask`.
