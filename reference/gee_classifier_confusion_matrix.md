# Computes a 2D confusion matrix for a classifier based on its training data (e.g., resubstitution ...

Computes a 2D confusion matrix for a classifier based on its training
data (e.g., resubstitution error). Axis 0 of the matrix corresponds to
the input classes and axis 1 corresponds to the output classes. The rows
and columns start at class 0 and increase sequentially up to the maximum
class value, so some rows or columns might be empty if the input classes
aren't 0-based or sequential.

## Usage

``` r
gee_classifier_confusion_matrix(classifier)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- classifier:

  (`Classifier`) The classifier to use.

## Value

A lazy Earth Engine object of type `ConfusionMatrix`.

## Details

Calls the Earth Engine algorithm `Classifier.confusionMatrix`.
