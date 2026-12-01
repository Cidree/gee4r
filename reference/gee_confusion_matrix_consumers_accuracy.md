# Computes the consumer's accuracy (reliability) of a confusion matrix defined as (correct / total)...

Computes the consumer's accuracy (reliability) of a confusion matrix
defined as (correct / total) for each row.

## Usage

``` r
gee_confusion_matrix_consumers_accuracy(confusion_matrix)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- confusion_matrix:

  (`ConfusionMatrix`)

## Value

A lazy Earth Engine object of type `Array`.

## Details

Calls the Earth Engine algorithm `ConfusionMatrix.consumersAccuracy`.
