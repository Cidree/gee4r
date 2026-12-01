# Calibrates Landsat DN to TOA reflectance and brightness temperature for Landsat and similar data

Calibrates Landsat DN to TOA reflectance and brightness temperature for
Landsat and similar data. For recently-acquired scenes calibration
coefficients are extracted from the image metadata; for older scenes the
coefficients are derived from: Chander, Gyanesh, Brian L. Markham, and
Dennis L. Helder. "Summary of current radiometric calibration
coefficients for Landsat MSS, TM, ETM+, and EO-1 ALI sensors." Remote
sensing of environment 113.5 (2009): 893-903.

## Usage

``` r
gee_landsat_toa(input)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- input:

  (`Image<unknown bands>`) The Landsat image to process.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Landsat.TOA`.
