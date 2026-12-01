# Calibrates each band of an image by applying linear transformation with slope \`RADIANCE_MULT_BAND...

Calibrates each band of an image by applying linear transformation with
slope \`RADIANCE_MULT_BAND_N\` and y-intercept \`RADIANCE_ADD_BAND_N\`;
these values are extracted from the image metadata.

## Usage

``` r
gee_landsat_calibrated_radiance(image)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The input Landsat image.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Landsat.calibratedRadiance`.
