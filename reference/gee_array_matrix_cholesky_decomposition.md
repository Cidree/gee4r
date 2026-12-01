# Calculates the Cholesky decomposition of a matrix

Calculates the Cholesky decomposition of a matrix. The Cholesky
decomposition is a decomposition into the form L \* L' where L is a
lower triangular matrix. The input must be a symmetric positive-definite
matrix. Returns a dictionary with 1 entry named 'L'.

## Usage

``` r
gee_array_matrix_cholesky_decomposition(array)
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

Calls the Earth Engine algorithm `Array.matrixCholeskyDecomposition`.
