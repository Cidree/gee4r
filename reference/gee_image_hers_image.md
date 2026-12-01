# Computes the Histogram Error Ring Statistic (HERS) for each pair of pixels in each band present i...

Computes the Histogram Error Ring Statistic (HERS) for each pair of
pixels in each band present in both images. Only the bands for which
HERS could be computed are returned.

## Usage

``` r
gee_image_hers_image(
  image,
  image2,
  radius,
  buckets = NULL,
  peak_width_scale = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The input image.

- image2:

  (`Image<unknown bands>`) The image to compare.

- radius:

  (`Integer`) The radius of the window.

- buckets:

  (`Integer`) The number of HERS buckets. Optional. Server default:
  `100`.

- peak_width_scale:

  (`Float`) The HERS peak width scale. Optional. Server default: `1`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.hersImage`.
