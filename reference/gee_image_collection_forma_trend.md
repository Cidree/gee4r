# Computes the long and short term trends of a time series or optionally, the trends of the ratio o...

Computes the long and short term trends of a time series or optionally,
the trends of the ratio of the time series and a covariate. The long
term trend is estimated from the linear term of a regression on the full
time series. The short term trend is computed as the windowed minimum
over the time series. \<p\>The time series and covariate series are
expected to contain a single band each, and the time series is expected
to be evenly spaced in time. The output is 4 float bands: the long and
short term trends, the t-test of the long term trend against the time
series, and the Bruce Hansen test of parameter stability.

## Usage

``` r
gee_image_collection_forma_trend(
  time_series,
  covariates = NULL,
  window_size = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- time_series:

  (`ImageCollection`) Collection from which to extract trends.

- covariates:

  (`ImageCollection`) Cofactors to use in the trend analysis. Optional.

- window_size:

  (`Integer`) Short term trend analysis window size, in images.
  Optional. Server default: `6`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `ImageCollection.formaTrend`.
