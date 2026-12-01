# Creates a visualization image by assigning a random color to each unique value of the pixels of t...

Creates a visualization image by assigning a random color to each unique
value of the pixels of the first band. The first three bands of the
output image will contain 8-bit R, G and B values, followed by all bands
of the input image.

## Usage

``` r
gee_image_random_visualizer(image)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) Image with at least one band.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.randomVisualizer`.
