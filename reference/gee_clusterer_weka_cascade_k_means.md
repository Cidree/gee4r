# Cascade simple k-means selects the best k according to the Calinski-Harabasz criterion

Cascade simple k-means selects the best k according to the
Calinski-Harabasz criterion. For more information see: Calinski, T. and
J. Harabasz. 1974. A dendrite method for cluster analysis. Commun. Stat.
3: 1-27.

## Usage

``` r
gee_clusterer_weka_cascade_k_means(
  min_clusters = NULL,
  max_clusters = NULL,
  restarts = NULL,
  manual = NULL,
  init = NULL,
  distance_function = NULL,
  max_iterations = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- min_clusters:

  (`Integer`) Min number of clusters. Optional. Server default: `2`.

- max_clusters:

  (`Integer`) Max number of clusters. Optional. Server default: `10`.

- restarts:

  (`Integer`) Number of restarts. Optional. Server default: `10`.

- manual:

  (`Boolean`) Manually select the number of clusters. Optional. Server
  default: `false`.

- init:

  (`Boolean`) Set whether to initialize using the probabilistic farthest
  first like method of the k-means++ algorithm (rather than the standard
  random selection of initial cluster centers). Optional. Server
  default: `false`.

- distance_function:

  (`String`) Distance function to use. Options are: Euclidean and
  Manhattan. Optional. Server default: `"Euclidean"`.

- max_iterations:

  (`Integer`) Maximum number of iterations for k-means. Optional.

## Value

A lazy Earth Engine object of type `Clusterer`.

## Details

Calls the Earth Engine algorithm `Clusterer.wekaCascadeKMeans`.
