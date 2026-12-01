# Translate the input image

Translate the input image.

## Usage

``` r
gee_image_translate(input, x, y, units = NULL, proj = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- input:

  (`Image<unknown bands>`)

- x:

  (`Float`) The amount to translate the image in the x direction.

- y:

  (`Float`) The amount to translate the image in the y direction.

- units:

  (`String`) The units for x and y; 'meters' or 'pixels'. Optional.
  Server default: `"meters"`.

- proj:

  (`Projection`) The projection in which to translate the image;
  defaults to the projection of the first band. Optional.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.translate`.
