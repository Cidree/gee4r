# Vegetation Regeneration and Disturbance Estimates through Time, forest change detection algorithm

Vegetation Regeneration and Disturbance Estimates through Time, forest
change detection algorithm. This algorithm generates a yearly clear-sky
composite from satellite imagery, calculates a spectral vegetation index
for each pixel in that composite, spatially segments the vegetation
index image into patches, temporally divides the time series into
differently sloped segments, and then labels those segments as
disturbed, stable, or regenerating. Segmentation at both the spatial and
temporal steps are performed using total variation regularization.
\<p\>The output consists of a 1D array per pixel containing the slope of
fitted trend lines. Negative values indicate disturbance and positive
values regeneration. \<p\>See: Hughes, M.J., Kaylor, S.D. and Hayes,
D.J., 2017. Patch-based forest change detection from Landsat time
series. Forests, 8(5), p.166.

## Usage

``` r
gee_temporal_segmentation_verdet(
  time_series,
  tolerance = NULL,
  alpha = NULL,
  n_runs = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- time_series:

  (`ImageCollection`) Collection from which to extract VeRDET scores.
  This collection is expected to contain 1 image for each year, sorted
  temporally.

- tolerance:

  (`Float`) Convergence tolerance. Optional. Server default: `0.0001`.

- alpha:

  (`Float`) Regularization parameter for segmentation. Optional. Server
  default: `0.0333`.

- n_runs:

  (`Integer`) Maximum number of runs for convergence. Optional. Server
  default: `100`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `TemporalSegmentation.Verdet`.
