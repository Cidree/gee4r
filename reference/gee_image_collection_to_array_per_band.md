# Concatenates multiple images into a single array image

Concatenates multiple images into a single array image.

## Usage

``` r
gee_image_collection_to_array_per_band(
  collection,
  axis = NULL,
  drop_masked = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- collection:

  (`ImageCollection`) Images to concatenate. A separate concatenation is
  done per band, so all the images must have the same dimensionality and
  shape per band, except length along the concatenation axis.

- axis:

  (`Integer`) Axis to concatenate along; must be at least 0 and at most
  the minimum dimension of any band in the collection. Optional. Server
  default: `0`.

- drop_masked:

  (`Boolean`) If false (the default), the mask value of the output pixel
  is the minimum of the masks of the input pixels. If any image in the
  collection within the computation bounding box is completely masked at
  a pixel, that output pixel will be masked. As a result, every unmasked
  output pixel array will have the same size. If true, the mask value of
  the output pixel is the maximum of the mask of the inputs. Completely
  masked images at that pixel are ignored and do not contribute data to
  the output array. The output arrays will therefore not necessarily
  have the same size for each pixel. Optional. Server default: `false`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `ImageCollection.toArrayPerBand`.
