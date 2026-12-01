# Solves for x in the matrix equation A \* x = B, finding a least-squares solution if A is overdeter...

Solves for x in the matrix equation A \* x = B, finding a least-squares
solution if A is overdetermined for each matched pair of bands in image1
and image2. If either image1 or image2 has only 1 band, then it is used
against all the bands in the other image. If the images have the same
number of bands, but not the same names, they're used pairwise in the
natural order. The output bands are named for the longer of the two
inputs, or if they're equal in length, in image1's order. The type of
the output pixels is the union of the input types.

## Usage

``` r
gee_image_matrix_solve(image1, image2)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image1:

  (`Image<unknown bands>`) The image from which the left operand bands
  are taken.

- image2:

  (`Image<unknown bands>`) The image from which the right operand bands
  are taken.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.matrixSolve`.
