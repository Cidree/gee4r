# Computes a square diagonal matrix from a single column matrix

Computes a square diagonal matrix from a single column matrix.

## Usage

``` r
gee_image_matrix_to_diag(value)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- value:

  (`Image<unknown bands>`) The image to which the operation is applied.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.matrixToDiag`.
