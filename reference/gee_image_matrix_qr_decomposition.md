# Calculates the QR-decomposition of a matrix into two matrices Q and R such that input = QR, where...

Calculates the QR-decomposition of a matrix into two matrices Q and R
such that input = QR, where Q is orthogonal, and R is upper triangular.
Returns an image with bands named 'Q' and 'R'.

## Usage

``` r
gee_image_matrix_qr_decomposition(image)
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

Calls the Earth Engine algorithm `Image.matrixQRDecomposition`.
