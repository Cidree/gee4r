# Computes the X and Y discrete derivatives for each band in the input image, in pixel coordinates

Computes the X and Y discrete derivatives for each band in the input
image, in pixel coordinates. \<p\>For each band of the input image, the
output image will have two bands named with the suffixes \`\_x\` and
\`\_y\`, containing the respective derivatives.

## Usage

``` r
gee_image_derivative(image)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The input image.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.derivative`.
