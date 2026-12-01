# Superpixel clustering based on SNIC (Simple Non-Iterative Clustering)

Superpixel clustering based on SNIC (Simple Non-Iterative Clustering).
Outputs a band of cluster IDs and the per-cluster averages for each of
the input bands. If the 'seeds' image isn't provided as input, the
output will include a 'seeds' band containing the generated seed
locations. \<p\>See: Achanta, Radhakrishna and Susstrunk, Sabine,
'Superpixels and Polygons using Simple Non-Iterative Clustering', CVPR,
2017.

## Usage

``` r
gee_image_segmentation_snic(
  image,
  size = NULL,
  compactness = NULL,
  connectivity = NULL,
  neighborhood_size = NULL,
  seeds = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The input image for clustering.

- size:

  (`Integer`) The superpixel seed location spacing, in pixels. If
  'seeds' image is provided, no grid is produced. Optional. Server
  default: `5`.

- compactness:

  (`Float`) Compactness factor. Larger values cause clusters to be more
  compact (square). Setting this to 0 disables spatial distance
  weighting. Optional. Server default: `1`.

- connectivity:

  (`Integer`) Connectivity. Either 4 or 8. Optional. Server default:
  `8`.

- neighborhood_size:

  (`Integer`) Tile neighborhood size (to avoid tile boundary artifacts).
  Defaults to 2 \* size. Optional.

- seeds:

  (`Image<unknown bands>`) If provided, any non-zero valued pixels are
  used as seed locations. Pixels that touch (as specified by
  'connectivity') are considered to belong to the same cluster.
  Optional.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.Segmentation.SNIC`.
