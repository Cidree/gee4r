# Performs conditional replacement of values

Performs conditional replacement of values. \<p\>For each pixel in each
band of 'input', if the corresponding pixel in 'test' is nonzero, output
the corresponding pixel in value, otherwise output the input pixel.
\<p\>If at a given pixel, either test or value is masked, the input
value is used. If the input is masked, nothing is done. \<p\>The output
bands have the same names as the input bands. The output type of each
band is the larger of the input and value types. The output image
retains the metadata and footprint of the input image.

## Usage

``` r
gee_image_where(input, test, value)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- input:

  (`Image<unknown bands>`) The input image.

- test:

  (`Image<unknown bands>`) The test image. The pixels of this image
  determine which of the input pixels are returned. If this is a single
  band, it is used for all bands in the input image. This may not be an
  array image.

- value:

  (`Image<unknown bands>`) The output value to use where test is not
  zero. If this is a single band, it is used for all bands in the input
  image.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.where`.
