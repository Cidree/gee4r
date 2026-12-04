# Computes the Fbeta-score for the confusion matrix

Computes the Fbeta-score for the confusion matrix.

## Usage

``` r
gee_confusion_matrix_fscore(confusion_matrix, beta = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- confusion_matrix:

  (`ConfusionMatrix`)

- beta:

  (`Float`) A factor indicating how much more important recall is than
  precision. The standard F-score is equivalent to setting beta to one.
  Optional. Server default: `1`.

## Value

A lazy Earth Engine object of type `Array`.

## Details

Calls the Earth Engine algorithm `ConfusionMatrix.fscore`.
