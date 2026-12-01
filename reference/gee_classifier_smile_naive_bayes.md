# Creates an empty Naive Bayes classifier

Creates an empty Naive Bayes classifier. This classifier assumes that
the feature vector consists of positive integers, and negative inputs
are discarded.

## Usage

``` r
gee_classifier_smile_naive_bayes(lambda = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- lambda:

  (`Float`) A smoothing lambda. Used to avoid assigning zero probability
  to classes not seen during training, instead using lambda / (lambda \*
  nFeatures). Optional. Server default: `1e-06`.

## Value

A lazy Earth Engine object of type `Classifier`.

## Details

Calls the Earth Engine algorithm `Classifier.smileNaiveBayes`.
