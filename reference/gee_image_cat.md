# Combines a list of images into a single image which contains all bands from all of the images

Combines a list of images into a single image which contains all bands
from all of the images. \<p\>If two or more bands share a name, they are
suffixed with an incrementing index. \<p\>The resulting image will have
the metadata from the first input image, only. \<p\>This function will
promote constant values into constant images.

## Usage

``` r
gee_image_cat(images)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- images:

  (`List<Object>`) The list of images to combine.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.cat`.
