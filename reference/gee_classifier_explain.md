# Describe the results of a trained classifier

Describe the results of a trained classifier.

## Usage

``` r
gee_classifier_explain(classifier)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- classifier:

  (`Classifier`) The classifier to describe.

## Value

A lazy Earth Engine object of type `Dictionary`.

## Details

Calls the Earth Engine algorithm `Classifier.explain`.
