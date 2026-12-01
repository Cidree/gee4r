# Vegetation Change Tracker, an automated approach for reconstructing recent forest disturbance his...

Vegetation Change Tracker, an automated approach for reconstructing
recent forest disturbance history using dense Landsat time series
stacks. \<p\>The output is a 2D array per pixel containing 6 rows x N
years. The output rows contain: input years, VCT landcover mask,
magnitude in terms of the UD composite, magnitude of disturbance in B4,
magnitude of disturbance in NDVI, magnitude of disturbance in dNBR.
\<p\>See: Huang, C., Goward, S.N., Masek, J.G., Thomas, N., Zhu, Z. and
Vogelmann, J.E., 2010. An automated approach for reconstructing recent
forest disturbance history using dense Landsat time series stacks.
Remote Sensing of Environment, 114(1), pp.183-198.

## Usage

``` r
gee_temporal_segmentation_vct(
  time_series,
  land_cover,
  max_ud = NULL,
  min_ndvi = NULL,
  for_thr_max = NULL,
  n_years = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- time_series:

  (`ImageCollection`) Collection from which to extract VCT disturbances,
  containing the bands: B3, B4, B5, B7, thermal, NDVI, DNBR, and COMP.
  This collection is expected to contain 1 image for each year, sorted
  by time.

- land_cover:

  (`ImageCollection`) Collection from which to extract VCT masks. This
  collection is expected to contain 1 image for each image in the
  timeSeries, sorted by time.

- max_ud:

  (`Float`) Maximum Z-score composite value for detecting forest.
  Optional. Server default: `4`.

- min_ndvi:

  (`Float`) Minimum NDVI value for forest. Optional. Server default:
  `0.45`.

- for_thr_max:

  (`Float`) Maximum threshold for forest. Optional. Server default: `3`.

- n_years:

  (`Integer`) Maximum number of years. Optional. Server default: `30`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `TemporalSegmentation.VCT`.
