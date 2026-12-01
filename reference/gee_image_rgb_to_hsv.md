# Transforms the image from the RGB color space to the HSV color space

Transforms the image from the RGB color space to the HSV color space.
Expects a 3-band image in the range \[0, 1\], and produces 3 bands: hue,
saturation and value with values in the range \[0, 1\].

## Usage

``` r
gee_image_rgb_to_hsv(image)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The image to transform.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.rgbToHsv`.
