# Selects seed pixels for clustering

Selects seed pixels for clustering.

## Usage

``` r
gee_image_segmentation_seed_grid(size = NULL, grid_type = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- size:

  (`Integer`) The superpixel seed location spacing, in pixels. Optional.
  Server default: `5`.

- grid_type:

  (`String`) Type of grid. One of 'square' or 'hex'. Optional. Server
  default: `"square"`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.Segmentation.seedGrid`.
