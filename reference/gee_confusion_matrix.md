# Creates a confusion matrix

Creates a confusion matrix. Axis 0 (the rows) of the matrix correspond
to the actual values, and Axis 1 (the columns) to the predicted values.

## Usage

``` r
gee_confusion_matrix(array, order = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- array:

  (`Object`) A square, 2D array of integers, representing the confusion
  matrix. Note that unlike the ee.Array constructor, this argument
  cannot take a list.

- order:

  (`List<Integer>`) The row and column size and order, for
  non-contiguous or non-zero based matrices. Optional.

## Value

A lazy Earth Engine object of type `ConfusionMatrix`.

## Details

Calls the Earth Engine algorithm `ConfusionMatrix`.
