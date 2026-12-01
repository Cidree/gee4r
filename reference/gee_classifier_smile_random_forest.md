# Creates an empty Random Forest classifier

Creates an empty Random Forest classifier.

## Usage

``` r
gee_classifier_smile_random_forest(
  number_of_trees,
  variables_per_split = NULL,
  min_leaf_population = NULL,
  bag_fraction = NULL,
  max_nodes = NULL,
  seed = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- number_of_trees:

  (`Integer`) The number of decision trees to create.

- variables_per_split:

  (`Integer`) The number of variables per split. If unspecified, uses
  the square root of the number of variables. Optional.

- min_leaf_population:

  (`Integer`) Only create nodes whose training set contains at least
  this many points. Optional. Server default: `1`.

- bag_fraction:

  (`Float`) The fraction of input to bag per tree. Optional. Server
  default: `0.5`.

- max_nodes:

  (`Integer`) The maximum number of leaf nodes in each tree. If
  unspecified, defaults to no limit. Optional.

- seed:

  (`Integer`) The randomization seed. Optional. Server default: `0`.

## Value

A lazy Earth Engine object of type `Classifier`.

## Details

Calls the Earth Engine algorithm `Classifier.smileRandomForest`.
