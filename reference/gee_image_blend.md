# Overlays one image on top of another

Overlays one image on top of another. The images are blended together
using the masks as opacity. If either of the images has only 1 band, it
is replicated to match the number of bands in the other image.

## Usage

``` r
gee_image_blend(bottom, top)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- bottom:

  (`Image<unknown bands>`) The bottom image.

- top:

  (`Image<unknown bands>`) The top image.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.blend`.
