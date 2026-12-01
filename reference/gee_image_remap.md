# Maps from input values to output values, represented by two parallel lists

Maps from input values to output values, represented by two parallel
lists. Any input values not included in the input list are either set to
defaultValue if it is given or masked if it isn't. Note that inputs
containing floating point values might sometimes fail to match due to
floating point precision errors.

## Usage

``` r
gee_image_remap(image, from, to, default_value = NULL, band_name = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The image to which the remapping is applied.

- from:

  (`List<Object>`) The source values (numbers or ee.Array). All values
  in this list will be mapped to the corresponding value in 'to'.

- to:

  (`List<Object>`) The destination values (numbers or ee.Array). These
  are used to replace the corresponding values in 'from'. Must have the
  same number of values as 'from'.

- default_value:

  (`Object`) The default value to replace values that weren't matched by
  a value in 'from'. If not specified, unmatched values are masked out.
  Optional.

- band_name:

  (`String`) The name of the band to remap. If not specified, the first
  band in the image is used. Optional.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.remap`.
