# Computes the Cloud Displacement Index (CDI) from a Sentinel-2 Level 1C image

Computes the Cloud Displacement Index (CDI) from a Sentinel-2 Level 1C
image. CDI is a measure of the optical separation in elevated objects
due to sensor parallax. \<p\>Returns a floating point band named "cdi".
\<p\>See Frantz, D., Hass, E., Uhl, A., Stoffels, J., & Hill, J. (2018).
Improvement of the Fmask algorithm for Sentinel-2 images: Separating
clouds from bright surfaces based on parallax effects. Remote sensing of
environment, 215, 471-481.

## Usage

``` r
gee_sentinel2_cdi(source)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- source:

  (`Image<unknown bands>`) The source image.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Sentinel2.CDI`.
