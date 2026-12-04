# Calculates the LU matrix decomposition such that P \* input=L \* U, where L is lower triangular (wi...

Calculates the LU matrix decomposition such that P \* input=L \* U,
where L is lower triangular (with unit diagonal terms), U is upper
triangular and P is a partial pivot permutation matrix. The input matrix
must be square. Returns an image with bands named 'L', 'U' and 'P'.

## Usage

``` r
gee_image_matrix_lu_decomposition(image)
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

Calls the Earth Engine algorithm `Image.matrixLUDecomposition`.
