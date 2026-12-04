# Calculates the Singular Value Decomposition of the input matrix into U \* S \* V', such that U and ...

Calculates the Singular Value Decomposition of the input matrix into U
\* S \* V', such that U and V are orthogonal and S is diagonal. Returns
a dictionary with entries named 'U', 'S' and 'V'.

## Usage

``` r
gee_array_matrix_singular_value_decomposition(array)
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

Calls the Earth Engine algorithm
`Array.matrixSingularValueDecomposition`.
