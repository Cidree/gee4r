# Extracts a rectangular region of pixels from an image into a ND array per band

Extracts a rectangular region of pixels from an image into a ND array
per band. The arrays are returned in a feature retaining the same
properties as the image and a geometry the same as that used to sample
the image (or the image footprint if unspecified). Each band is sampled
in its input projection, and if no geometry is specified, sampled using
its footprint. For scalar bands, the output array is 2D. For array bands
the output array is (2+N)D where N is the number of dimensions in the
original band. If sampling array bands, all arrays must have the same
number of elements. If a band's sampled region is entirely masked and a
default array value is specified, the default array value is used
in-lieu of sampling the image.

## Usage

``` r
gee_image_sample_rectangle(
  image,
  region = NULL,
  properties = NULL,
  default_value = NULL,
  default_array_value = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The image to sample.

- region:

  (`Geometry`) The region whose projected bounding box is used to sample
  the image. Defaults to the footprint in each band. Optional.

- properties:

  (`List<String>`) The properties to copy over from the sampled image.
  Defaults to all non-system properties. Optional.

- default_value:

  (`Float`) A default value used when a sampled pixel is masked or
  outside a band's footprint. Optional.

- default_array_value:

  (`Array`) A default value used when a sampled array pixel is masked or
  outside a band's footprint. Optional.

## Value

A lazy Earth Engine object of type `Feature`.

## Details

Calls the Earth Engine algorithm `Image.sampleRectangle`.
