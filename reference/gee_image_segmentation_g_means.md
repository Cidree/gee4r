# Performs G-Means clustering on the input image

Performs G-Means clustering on the input image. Iteratively applies
k-means followed by a normality test to automatically determine the
number of clusters to use. The output contains a 'clusters' band
containing the integer ID of the cluster that each pixel belongs to.
\<p\>The algorithm can work either on a fixed grid of non-overlapping
cells (gridSize, which can be smaller than a tile) or on tiles with
overlap (neighborhoodSize). The default is to use tiles with no overlap.
Clusters in one cell or tile are unrelated to clusters in another. Any
cluster that spans a cell or tile boundary may receive two different
labels in the two halves. Any input pixels with partial masks are fully
masked in the output. This algorithm is only expected to perform well
for images with a narrow dynamic range (i.e., bytes or shorts).
\<p\>See: G. Hamerly and C. Elkan. 'Learning the k in k-means'. NIPS,
2003.

## Usage

``` r
gee_image_segmentation_g_means(
  image,
  num_iterations = NULL,
  p_value = NULL,
  neighborhood_size = NULL,
  grid_size = NULL,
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

- num_iterations:

  (`Integer`) Number of iterations. Default 10. Optional. Server
  default: `10`.

- p_value:

  (`Float`) Significance level for normality test. Optional. Server
  default: `50`.

- neighborhood_size:

  (`Integer`) Neighborhood size. The amount to extend each tile
  (overlap) when computing the clusters. This option is mutually
  exclusive with gridSize. Optional. Server default: `0`.

- grid_size:

  (`Integer`) Grid cell-size. If greater than 0, kMeans will be run
  independently on cells of this size. This has the effect of limiting
  the size of any cluster to be gridSize or smaller. This option is
  mutually exclusive with neighborhoodSize. Optional.

- unique_labels:

  (`Boolean`) If true, clusters are assigned unique IDs. Otherwise, they
  repeat per tile or grid cell. Optional. Server default: `true`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.Segmentation.GMeans`.
