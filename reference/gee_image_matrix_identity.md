# Creates an image where each pixel is a 2D identity matrix of the given size

Creates an image where each pixel is a 2D identity matrix of the given
size.

## Usage

``` r
gee_image_matrix_identity(size)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- size:

  (`Integer`) The length of each axis.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.matrixIdentity`.
