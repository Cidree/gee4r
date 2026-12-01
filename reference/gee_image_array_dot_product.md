# Computes the dot product of each pair of 1-D arrays in the bands of the input images

Computes the dot product of each pair of 1-D arrays in the bands of the
input images.

## Usage

``` r
gee_image_array_dot_product(image1, image2)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image1:

  (`Image<unknown bands>`) First array image of 1-D vectors.

- image2:

  (`Image<unknown bands>`) Second array image of 1-D vectors.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.arrayDotProduct`.
