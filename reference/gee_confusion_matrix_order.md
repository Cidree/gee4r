# Returns the name and order of the rows and columns of the matrix

Returns the name and order of the rows and columns of the matrix.

## Usage

``` r
gee_confusion_matrix_order(confusion_matrix)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- confusion_matrix:

  (`ConfusionMatrix`)

## Value

A lazy Earth Engine object of type `List`.

## Details

Calls the Earth Engine algorithm `ConfusionMatrix.order`.
