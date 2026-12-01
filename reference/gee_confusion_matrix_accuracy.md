# Computes the overall accuracy of a confusion matrix defined as correct / total

Computes the overall accuracy of a confusion matrix defined as correct /
total.

## Usage

``` r
gee_confusion_matrix_accuracy(confusion_matrix)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- confusion_matrix:

  (`ConfusionMatrix`)

## Value

A lazy Earth Engine object of type `Float`.

## Details

Calls the Earth Engine algorithm `ConfusionMatrix.accuracy`.
