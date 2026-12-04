# Calculates the Singular Value Decomposition of the input matrix into U \* S \* V', such that U and ...

Calculates the Singular Value Decomposition of the input matrix into U
\* S \* V', such that U and V are orthogonal and S is diagonal. Returns
an image with bands named 'U', 'S' and 'V'.

## Usage

``` r
gee_image_matrix_singular_value_decomposition(image)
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

Calls the Earth Engine algorithm
`Image.matrixSingularValueDecomposition`.
