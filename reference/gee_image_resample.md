# An algorithm that returns an image identical to its argument, but which uses bilinear or bicubic ...

An algorithm that returns an image identical to its argument, but which
uses bilinear or bicubic interpolation (rather than the default
nearest-neighbor) to compute pixels in projections other than its native
projection or other levels of the same image pyramid. \<p\>This relies
on the input image's default projection being meaningful, and so cannot
be used on composites, for example. (Instead, you should resample the
images that are used to create the composite.)

## Usage

``` r
gee_image_resample(image, mode = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The Image to resample.

- mode:

  (`String`) The interpolation mode to use. One of 'bilinear' or
  'bicubic'. Optional. Server default: `"bilinear"`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.resample`.
