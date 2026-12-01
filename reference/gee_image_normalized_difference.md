# Computes the normalized difference between two bands

Computes the normalized difference between two bands. If the bands to
use are not specified, uses the first two bands. The normalized
difference is computed as (first − second) / (first + second). \<p\>Note
that the returned image band name is 'nd', the input image properties
are not retained in the output image, and a negative pixel value in
either input band will cause the output pixel to be masked. To avoid
masking negative input values, use \`ee.Image.expression()\` to compute
normalized difference.

## Usage

``` r
gee_image_normalized_difference(input, band_names = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- input:

  (`Image<unknown bands>`) The input image.

- band_names:

  (`List<String>`) A list of names specifying the bands to use. If not
  specified, the first and second bands are used. Optional.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.normalizedDifference`.
