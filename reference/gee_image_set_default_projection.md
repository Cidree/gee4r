# Set a default projection to be applied to this image

Set a default projection to be applied to this image. The projection's
resolution may be overridden by later operations.

## Usage

``` r
gee_image_set_default_projection(
  image,
  crs,
  crs_transform = NULL,
  scale = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The image to reproject.

- crs:

  (`Projection`) The CRS to project the image to.

- crs_transform:

  (`List<Float>`) The list of CRS transform values. This is a row-major
  ordering of the 3x2 transform matrix. This option is mutually
  exclusive with the scale option, and replaces any transform already on
  the projection. Optional.

- scale:

  (`Float`) If scale is specified, then the projection is scaled by
  dividing the specified scale value by the nominal size of a meter in
  the specified projection. If scale is not specified, then the scale of
  the given projection will be used. Optional.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.setDefaultProjection`.
