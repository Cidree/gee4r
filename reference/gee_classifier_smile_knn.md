# Creates an empty k-NN classifier

Creates an empty k-NN classifier.

## Usage

``` r
gee_classifier_smile_knn(k = NULL, search_method = NULL, metric = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- k:

  (`Integer`) The number of neighbors for classification. Optional.
  Server default: `1`.

- search_method:

  (`String`) Search method. The following are valid \[AUTO,
  LINEAR_SEARCH, KD_TREE, COVER_TREE\]: - \`AUTO\` Chooses between
  KD_TREE and COVER_TREE depending on the dimension count. If the
  features have less than 10 dimensions KD_TREE is used. -
  \`LINEAR_SEARCH\` More performant than space partitioning approaches
  (such as K-D trees) in higher dimensional spaces. - \`KD_TREE\`
  Nearest neighbor search method using a space-partitioning dataset
  structure for organizing points in a k-dimensional space. KD-trees are
  not suitable for efficiently finding the nearest neighbor in high
  dimensional spaces. As a general rule, if the dimensionality is D then
  number of points in the dataset, N, should be N \>\> 2^D. -
  \`COVER_TREE\` Cover tree is a data structure for generic nearest
  neighbor search, which is especially efficient in spaces with small
  intrinsic dimension. Results may vary between the different search
  methods for distance ties and probability values. Since performance
  and results may vary, consult with SMILE's documentation and other
  literature. Optional. Server default: `"AUTO"`.

- metric:

  (`String`) The distance metric to use. NOTE: KD_TREE (and AUTO for low
  dimensions) will not use the metric selected. Options are: -
  \`EUCLIDEAN\` - Euclidean distance. - \`MAHALANOBIS\` - Mahalanobis
  distance. - \`MANHATTAN\` - Manhattan distance. - \`BRAYCURTIS\` -
  Bray-Curtis distance. Optional. Server default: `"EUCLIDEAN"`.

## Value

A lazy Earth Engine object of type `Classifier`.

## Details

The k-nearest neighbor algorithm (k-NN) is a method for classifying
objects by a majority vote of its neighbors, with the object being
assigned to the class most common amongst its k nearest neighbors (k is
a positive integer, typically small, typically odd).

Calls the Earth Engine algorithm `Classifier.smileKNN`.
