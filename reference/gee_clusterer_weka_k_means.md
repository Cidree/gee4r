# Cluster data using the k-means algorithm

Cluster data using the k-means algorithm. Can use either the Euclidean
distance (default) or the Manhattan distance. If the Manhattan distance
is used, then centroids are computed as the component-wise median rather
than mean. For more information see: D. Arthur, S. Vassilvitskii:
k-means++: the advantages of careful seeding. In: Proceedings of the
eighteenth annual ACM-SIAM symposium on Discrete algorithms, 1027-1035,
2007.

## Usage

``` r
gee_clusterer_weka_k_means(
  n_clusters,
  init = NULL,
  canopies = NULL,
  max_candidates = NULL,
  periodic_pruning = NULL,
  min_density = NULL,
  t1 = NULL,
  t2 = NULL,
  distance_function = NULL,
  max_iterations = NULL,
  preserve_order = NULL,
  fast = NULL,
  seed = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- n_clusters:

  (`Integer`) Number of clusters.

- init:

  (`Integer`) Initialization method to use. 0 = random, 1 = k-means++, 2
  = canopy, 3 = farthest first. Optional. Server default: `0`.

- canopies:

  (`Boolean`) Use canopies to reduce the number of distance
  calculations. Optional. Server default: `false`.

- max_candidates:

  (`Integer`) Maximum number of candidate canopies to retain in memory
  at any one time when using canopy clustering. T2 distance plus, data
  characteristics, will determine how many candidate canopies are formed
  before periodic and final pruning are performed, which might result in
  exceess memory consumption. This setting avoids large numbers of
  candidate canopies consuming memory. Optional. Server default: `100`.

- periodic_pruning:

  (`Integer`) How often to prune low density canopies when using canopy
  clustering. Optional. Server default: `10000`.

- min_density:

  (`Integer`) Minimum canopy density, when using canopy clustering,
  below which a canopy will be pruned during periodic pruning. Optional.
  Server default: `2`.

- t1:

  (`Float`) The T1 distance to use when using canopy clustering. A value
  \< 0 is taken as a positive multiplier for T2. Optional. Server
  default: `-1.5`.

- t2:

  (`Float`) The T2 distance to use when using canopy clustering. Values
  \< 0 cause a heuristic based on attribute std. deviation to be used.
  Optional. Server default: `-1`.

- distance_function:

  (`String`) Distance function to use. Options are: Euclidean and
  Manhattan. Optional. Server default: `"Euclidean"`.

- max_iterations:

  (`Integer`) Maximum number of iterations. Optional.

- preserve_order:

  (`Boolean`) Preserve order of instances. Optional. Server default:
  `false`.

- fast:

  (`Boolean`) Enables faster distance calculations, using cut-off
  values. Disables the calculation/output of squared errors/distances.
  Optional. Server default: `false`.

- seed:

  (`Integer`) The randomization seed. Optional. Server default: `10`.

## Value

A lazy Earth Engine object of type `Clusterer`.

## Details

Calls the Earth Engine algorithm `Clusterer.wekaKMeans`.
