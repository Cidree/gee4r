# Exponentially Weighted Moving Average Change Detection

Exponentially Weighted Moving Average Change Detection. This algorithm
computes a harmonic model for the 'training' portion of the input data
and subtracts that from the original results. The residuals are then
subjected to Shewhart X-bar charts and an exponentially weighted moving
average. Disturbed pixels are indicated when the charts signal a
deviation from the given control limits. \<p\>The output is a 5 band
image containing the bands: \<ul\> \<li\>ewma: a 1D array of the EWMA
score for each input image. Negative values represent disturbance and
positive values represent recovery. \<li\>harmonicCoefficients: A 1-D
array of the computed harmonic coefficient pairs. The coefficients are
ordered as \[constant, sin0, cos0, sin1, cos1...\] \<li\>rmse: the RMSE
from the harmonic regression. \<li\>rSquared: r-squared value from the
harmonic regression. \<li\>residuals: 1D array of residuals from the
harmonic regression. \</ul\> See: Brooks, E.B., Wynne, R.H., Thomas,
V.A., Blinn, C.E. and Coulston, J.W., 2014. On-the-fly massively
multitemporal change detection using statistical quality control charts
and Landsat data. IEEE Transactions on Geoscience and Remote Sensing,
52(6), pp.3316-3332.

## Usage

``` r
gee_temporal_segmentation_ewmacd(
  time_series,
  vegetation_threshold,
  training_start_year,
  training_end_year,
  harmonic_count = NULL,
  x_bar_limit1 = NULL,
  x_bar_limit2 = NULL,
  lambda = NULL,
  lambdasigs = NULL,
  rounding = NULL,
  persistence = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- time_series:

  (`ImageCollection`) Collection from which to extract EWMA. This
  collection is expected to contain 1 image for each year and be sorted
  temporally.

- vegetation_threshold:

  (`Float`) Threshold for vegetation. Values below this are considered
  non-vegetation.

- training_start_year:

  (`Integer`) Start year of training period, inclusive.

- training_end_year:

  (`Integer`) End year of training period, exclusive.

- harmonic_count:

  (`Integer`) Number of harmonic function pairs (sine and cosine) used.
  Optional. Server default: `2`.

- x_bar_limit1:

  (`Float`) Threshold for initial training xBar limit. Optional. Server
  default: `1.5`.

- x_bar_limit2:

  (`Integer`) Threshold for running xBar limit. Optional. Server
  default: `20`.

- lambda:

  (`Float`) The 'lambda' tuning parameter weighting new years vs the
  running average. Optional. Server default: `0.3`.

- lambdasigs:

  (`Float`) EWMA control bounds, in units of standard deviations.
  Optional. Server default: `3`.

- rounding:

  (`Boolean`) Should rounding be performed for EWMA. Optional. Server
  default: `true`.

- persistence:

  (`Integer`) Minimum number of observations needed to consider a
  change. Optional. Server default: `3`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `TemporalSegmentation.Ewmacd`.
