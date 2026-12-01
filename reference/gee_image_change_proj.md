# Tweaks the projection of the input image, moving each pixel from its location in srcProj to the s...

Tweaks the projection of the input image, moving each pixel from its
location in srcProj to the same coordinates in dstProj.

## Usage

``` r
gee_image_change_proj(input, src_proj, dst_proj)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- input:

  (`Image<unknown bands>`)

- src_proj:

  (`Projection`) The original projection.

- dst_proj:

  (`Projection`) The new projection.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.changeProj`.
