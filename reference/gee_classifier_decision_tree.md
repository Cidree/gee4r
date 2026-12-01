# Creates a classifier that applies the given decision tree

Creates a classifier that applies the given decision tree.

## Usage

``` r
gee_classifier_decision_tree(tree_string)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- tree_string:

  (`String`) The decision tree, specified in the text format generated
  by R and other similar tools.

## Value

A lazy Earth Engine object of type `Classifier`.

## Details

Calls the Earth Engine algorithm `Classifier.decisionTree`.
