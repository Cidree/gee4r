# Interpolates a time series using a set of LandTrendr breakpoint years

Interpolates a time series using a set of LandTrendr breakpoint years.
For each input band in the timeSeries, outputs a new 1D array-valued
band containing the input values interpolated between the breakpoint
times identified by the vertices image. See the LandTrendr Algorithm for
more details.

## Usage

``` r
gee_temporal_segmentation_land_trendr_fit(
  time_series,
  vertices,
  spike_threshold = NULL,
  min_observations_needed = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- time_series:

  (`ImageCollection`) Time series to interpolate.

- vertices:

  (`Image<unknown bands>`) Vertices image. A 1D array of LandTrendr
  breakpoint years.

- spike_threshold:

  (`Float`) Threshold for dampening input spikes (1.0 means no
  dampening). Optional. Server default: `0.9`.

- min_observations_needed:

  (`Integer`) Min observations needed. Optional. Server default: `6`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `TemporalSegmentation.LandTrendrFit`.
