# Computes the Kappa statistic for the confusion matrix

Computes the Kappa statistic for the confusion matrix.

## Usage

``` r
gee_confusion_matrix_kappa(confusion_matrix)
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

Calls the Earth Engine algorithm `ConfusionMatrix.kappa`.
