# A Clusterer that implements the Learning Vector Quantization algorithm

A Clusterer that implements the Learning Vector Quantization algorithm.
For more details, see: T. Kohonen, "Learning Vector Quantization", The
Handbook of Brain Theory and Neural Networks, 2nd Edition, MIT Press,
2003, pp. 631-634.

## Usage

``` r
gee_clusterer_weka_lvq(
  num_clusters = NULL,
  learning_rate = NULL,
  epochs = NULL,
  normalize_input = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- num_clusters:

  (`Integer`) The number of clusters. Optional. Server default: `7`.

- learning_rate:

  (`Float`) The learning rate for the training algorithm. Value should
  be greater than 0 and less or equal to 1. Optional. Server default:
  `1`.

- epochs:

  (`Integer`) Number of training epochs. Value should be greater than or
  equal to 1. Optional. Server default: `1000`.

- normalize_input:

  (`Boolean`) Skip normalizing the attributes. Optional. Server default:
  `false`.

## Value

A lazy Earth Engine object of type `Clusterer`.

## Details

Calls the Earth Engine algorithm `Clusterer.wekaLVQ`.
