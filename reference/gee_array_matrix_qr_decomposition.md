# Calculates the QR-decomposition of a matrix into two matrices Q and R such that input = QR, where...

Calculates the QR-decomposition of a matrix into two matrices Q and R
such that input = QR, where Q is orthogonal, and R is upper triangular.
Returns a dictionary with entries named 'Q' and 'R'.

## Usage

``` r
gee_array_matrix_qr_decomposition(array)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- array:

  (`Array`) The array to decompose.

## Value

A lazy Earth Engine object of type `Dictionary`.

## Details

Calls the Earth Engine algorithm `Array.matrixQRDecomposition`.
