# Creates an empty CART classifier

Creates an empty CART classifier. See: \<p\>"Classification and
Regression Trees," L. Breiman, J. Friedman, R. Olshen, C. Stone.
\<br\>Chapman and Hall, 1984.

## Usage

``` r
gee_classifier_smile_cart(max_nodes = NULL, min_leaf_population = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- max_nodes:

  (`Integer`) The maximum number of leaf nodes in each tree. If
  unspecified, defaults to no limit. Optional.

- min_leaf_population:

  (`Integer`) Only create nodes whose training set contains at least
  this many points. Optional. Server default: `1`.

## Value

A lazy Earth Engine object of type `Classifier`.

## Details

Calls the Earth Engine algorithm `Classifier.smileCart`.
