# Computes the Moore-Penrose pseudoinverse of the matrix

Computes the Moore-Penrose pseudoinverse of the matrix.

## Usage

``` r
gee_array_matrix_pseudo_inverse(input)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- input:

  (`Array`) The input array.

## Value

A lazy Earth Engine object of type `Array`.

## Details

Calls the Earth Engine algorithm `Array.matrixPseudoInverse`.
