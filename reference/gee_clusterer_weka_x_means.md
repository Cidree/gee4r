# X-Means is K-Means with an efficient estimation of the number of clusters

X-Means is K-Means with an efficient estimation of the number of
clusters. For more information see: Dan Pelleg, Andrew W. Moore:
X-means: Extending K-means with Efficient Estimation of the Number of
Clusters. In: Seventeenth International Conference on Machine Learning,
727-734, 2000.

## Usage

``` r
gee_clusterer_weka_x_means(
  min_clusters = NULL,
  max_clusters = NULL,
  max_iterations = NULL,
  max_k_means = NULL,
  max_for_children = NULL,
  use_kd = NULL,
  cutoff_factor = NULL,
  distance_function = NULL,
  seed = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- min_clusters:

  (`Integer`) Minimum number of clusters. Optional. Server default: `2`.

- max_clusters:

  (`Integer`) Maximum number of clusters. Optional. Server default: `8`.

- max_iterations:

  (`Integer`) Maximum number of overall iterations. Optional. Server
  default: `3`.

- max_k_means:

  (`Integer`) The maximum number of iterations to perform in KMeans.
  Optional. Server default: `1000`.

- max_for_children:

  (`Integer`) The maximum number of iterations in KMeans that is
  performed on the child centers. Optional. Server default: `1000`.

- use_kd:

  (`Boolean`) Use a KDTree. Optional. Server default: `false`.

- cutoff_factor:

  (`Float`) Takes the given percentage of the split centroids if none of
  the children win. Optional. Server default: `0`.

- distance_function:

  (`String`) Distance function to use. Options are: Chebyshev,
  Euclidean, and Manhattan. Optional. Server default: `"Euclidean"`.

- seed:

  (`Integer`) The randomization seed. Optional. Server default: `10`.

## Value

A lazy Earth Engine object of type `Clusterer`.

## Details

Calls the Earth Engine algorithm `Clusterer.wekaXMeans`.
