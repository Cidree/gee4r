# Performs K-Means clustering on the input image

Performs K-Means clustering on the input image. Outputs a 1-band image
containing the ID of the cluster that each pixel belongs to. The
algorithm can work either on a fixed grid of non-overlapping cells
(gridSize, which can be smaller than a tile) or on tiles with overlap
(neighborhoodSize). The default is to use tiles with no overlap.
\<p\>Clusters in one cell or tile are unrelated to clusters in another.
Any cluster that spans a cell or tile boundary may receive two different
labels in the two halves. Any input pixels with partial masks are fully
masked in the output.

## Usage

``` r
gee_image_segmentation_k_means(
  image,
  num_clusters = NULL,
  num_iterations = NULL,
  neighborhood_size = NULL,
  grid_size = NULL,
  force_convergence = NULL,
  unique_labels = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The input image for clustering.

- num_clusters:

  (`Integer`) Number of clusters. Optional. Server default: `8`.

- num_iterations:

  (`Integer`) Number of iterations. Optional. Server default: `20`.

- neighborhood_size:

  (`Integer`) Neighborhood size. The amount to extend each tile
  (overlap) when computing the clusters. This option is mutually
  exclusive with gridSize. Optional. Server default: `0`.

- grid_size:

  (`Integer`) Grid cell-size. If greater than 0, kMeans will be run
  independently on cells of this size. This has the effect of limiting
  the size of any cluster to be gridSize or smaller. This option is
  mutually exclusive with neighborhoodSize. Optional.

- force_convergence:

  (`Boolean`) If true, an error is thrown if convergence is not achieved
  before numIterations. Optional. Server default: `false`.

- unique_labels:

  (`Boolean`) If true, clusters are assigned unique IDs. Otherwise, they
  repeat per tile or grid cell. Optional. Server default: `true`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.Segmentation.KMeans`.
