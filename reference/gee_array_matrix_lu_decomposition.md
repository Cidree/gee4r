# Calculates the LU matrix decomposition such that P \* input=L \* U, where L is lower triangular (wi...

Calculates the LU matrix decomposition such that P \* input=L \* U,
where L is lower triangular (with unit diagonal terms), U is upper
triangular and P is a partial pivot permutation matrix. The input matrix
must be square. Returns a dictionary with entries named 'L', 'U' and
'P'.

## Usage

``` r
gee_array_matrix_lu_decomposition(array)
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

Calls the Earth Engine algorithm `Array.matrixLUDecomposition`.
