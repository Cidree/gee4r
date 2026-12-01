# Computes the Histogram Error Ring Statistic (HERS) for each pixel in each band matching the keys ...

Computes the Histogram Error Ring Statistic (HERS) for each pixel in
each band matching the keys in the descriptor. Only the bands for which
HERS could be computed are returned.

## Usage

``` r
gee_image_hers_feature(image, reference, peak_width_scale = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The input image.

- reference:

  (`Dictionary<Array>`) The reference descriptor computed with
  ee.Feature.hersDescriptor(...).

- peak_width_scale:

  (`Float`) The HERS peak width scale. Optional. Server default: `1`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.hersFeature`.
