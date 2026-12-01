# Creates an empty Gradient Tree Boost classifier

Creates an empty Gradient Tree Boost classifier.

## Usage

``` r
gee_classifier_smile_gradient_tree_boost(
  number_of_trees,
  shrinkage = NULL,
  sampling_rate = NULL,
  max_nodes = NULL,
  loss = NULL,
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

- shrinkage:

  (`Float`) The shrinkage parameter in (0, 1\] controls the learning
  rate of procedure. Optional. Server default: `0.005`.

- sampling_rate:

  (`Float`) The sampling rate for stochastic tree boosting. Optional.
  Server default: `0.7`.

- max_nodes:

  (`Integer`) The maximum number of leaf nodes in each tree. If
  unspecified, defaults to no limit. Optional.

- loss:

  (`String`) Loss function for regression. One of: LeastSquares,
  LeastAbsoluteDeviation, Huber. Optional. Server default:
  `"LeastAbsoluteDeviation"`.

- seed:

  (`Integer`) The randomization seed. Optional. Server default: `0`.

## Value

A lazy Earth Engine object of type `Classifier`.

## Details

Calls the Earth Engine algorithm `Classifier.smileGradientTreeBoost`.
