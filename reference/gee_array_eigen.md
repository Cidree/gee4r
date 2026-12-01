# Computes the real eigenvectors and eigenvalues of a square 2D array of A rows and A columns

Computes the real eigenvectors and eigenvalues of a square 2D array of A
rows and A columns. Returns an array with A rows and A+1 columns, where
each row contains an eigenvalue in the first column, and the
corresponding eigenvector in the remaining A columns. The rows are
sorted by eigenvalue, in descending order. \<p\>This implementation uses
DecompositionFactory.eig() from https://ejml.org.

## Usage

``` r
gee_array_eigen(input)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- input:

  (`Array`) A square, 2D array from which to compute the eigenvalue
  decomposition.

## Value

A lazy Earth Engine object of type `Array`.

## Details

Calls the Earth Engine algorithm `Array.eigen`.
