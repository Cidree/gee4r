# Landsat-based detection of Trends in Disturbance and Recovery: temporally segments a time-series ...

Landsat-based detection of Trends in Disturbance and Recovery:
temporally segments a time-series of images by extracting the spectral
trajectories of change over time. The first band of each image is used
to find breakpoints, and those breakpoints are used to perform fitting
on all subsequent bands. The breakpoints are returned as a 2-D matrix of
4 rows and as many columns as images. The first two rows are the
original X and Y values. The third row contains the Y values fitted to
the estimated segments, and the 4th row contains a 1 if the
corresponding point was used as a segment vertex or 0 if not. Any
additional fitted bands are appended as rows in the output. Breakpoint
fitting assumes that increasing values represent disturbance and
decreasing values represent recovery. \<p\>See: Kennedy, R.E., Yang, Z.
and Cohen, W.B., 2010. Detecting trends in forest disturbance and
recovery using yearly Landsat time series: 1. LandTrendr - Temporal
segmentation algorithms. Remote Sensing of Environment, 114(12),
pp.2897-2910.

## Usage

``` r
gee_temporal_segmentation_land_trendr(
  time_series,
  max_segments,
  spike_threshold = NULL,
  vertex_count_overshoot = NULL,
  prevent_one_year_recovery = NULL,
  recovery_threshold = NULL,
  pval_threshold = NULL,
  best_model_proportion = NULL,
  min_observations_needed = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- time_series:

  (`ImageCollection`) Yearly time-series from which to extract
  breakpoints. The first band is used to find breakpoints, and all
  subsequent bands are fitted using those breakpoints.

- max_segments:

  (`Integer`) Maximum number of segments to be fitted on the time
  series.

- spike_threshold:

  (`Float`) Threshold for dampening the spikes (1.0 means no dampening).
  Optional. Server default: `0.9`.

- vertex_count_overshoot:

  (`Integer`) The initial model can overshoot the maxSegments + 1
  vertices by this amount. Later, it will be pruned down to
  maxSegments + 1. Optional. Server default: `3`.

- prevent_one_year_recovery:

  (`Boolean`) Prevent segments that represent one year recoveries.
  Optional. Server default: `false`.

- recovery_threshold:

  (`Float`) If a segment has a recovery rate faster than
  1/recoveryThreshold (in years), then the segment is disallowed.
  Optional. Server default: `0.25`.

- pval_threshold:

  (`Float`) If the p-value of the fitted model exceeds this threshold,
  then the current model is discarded and another one is fitted using
  the Levenberg-Marquardt optimizer. Optional. Server default: `0.1`.

- best_model_proportion:

  (`Float`) Allows models with more vertices to be chosen if their
  p-value is no more than (2 - bestModelProportion) times the p-value of
  the best model. Optional. Server default: `0.75`.

- min_observations_needed:

  (`Integer`) Min observations needed to perform output fitting.
  Optional. Server default: `6`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `TemporalSegmentation.LandTrendr`.
