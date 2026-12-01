# Warps an image using an image of displacements

Warps an image using an image of displacements.

## Usage

``` r
gee_image_displace(image, displacement, mode = NULL, max_offset = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The image to warp.

- displacement:

  (`Image<unknown bands>`) An image containing displacement values. The
  first band is interpreted as the 'X' displacement and the second as
  the 'Y' displacement. Each displacement pixel is a \[dx,dy\] vector
  added to the pixel location to determine the corresponding pixel
  location in 'image'. Displacements are interpreted as meters in the
  default projection of the displacement image.

- mode:

  (`String`) The interpolation mode to use. One of 'nearest_neighbor',
  'bilinear', or 'bicubic'. Optional. Server default: `"bicubic"`.

- max_offset:

  (`Float`) The maximum absolute offset in the displacement image.
  Providing this may improve processing performance. Optional.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.displace`.
