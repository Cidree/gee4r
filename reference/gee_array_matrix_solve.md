# Solves for x in the matrix equation A \* x = B, finding a least-squares solution if A is overdeter...

Solves for x in the matrix equation A \* x = B, finding a least-squares
solution if A is overdetermined.

## Usage

``` r
gee_array_matrix_solve(left, right)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- left:

  (`Array`) The left-hand value.

- right:

  (`Array`) The right-hand value.

## Value

A lazy Earth Engine object of type `Array`.

## Details

Calls the Earth Engine algorithm `Array.matrixSolve`.
