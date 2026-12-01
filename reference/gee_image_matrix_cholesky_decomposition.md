# Calculates the Cholesky decomposition of a matrix

Calculates the Cholesky decomposition of a matrix. The Cholesky
decomposition is a decomposition into the form L \* L' where L is a
lower triangular matrix. The input must be a symmetric positive-definite
matrix. Returns an image with 1 band named 'L'.

## Usage

``` r
gee_image_matrix_cholesky_decomposition(image)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) Image of 2-D matrices to be decomposed.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.matrixCholeskyDecomposition`.
