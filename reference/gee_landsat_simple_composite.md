# Computes a Landsat TOA composite from a collection of raw Landsat scenes

Computes a Landsat TOA composite from a collection of raw Landsat
scenes. It applies standard TOA calibration and then assigns a cloud
score to each pixel using the SimpleLandsatCloudScore algorithm. It
selects the lowest possible range of cloud scores at each point and then
computes per-band percentile values from the accepted pixels. This
algorithm also uses the LandsatPathRowLimit algorithm to select only the
least-cloudy scenes in regions where more than maxDepth input scenes are
available.

## Usage

``` r
gee_landsat_simple_composite(
  collection,
  percentile = NULL,
  cloud_score_range = NULL,
  max_depth = NULL,
  as_float = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- collection:

  (`ImageCollection`) The raw Landsat ImageCollection to composite.

- percentile:

  (`Integer`) The percentile value to use when compositing each band.
  Optional. Server default: `50`.

- cloud_score_range:

  (`Integer`) The size of the range of cloud scores to accept per pixel.
  Optional. Server default: `10`.

- max_depth:

  (`Integer`) An approximate limit on the maximum number of scenes used
  to compute each pixel. Optional. Server default: `40`.

- as_float:

  (`Boolean`) If true, output bands are in the same units as the
  Landsat.TOA algorithm; if false, TOA values are converted to uint8 by
  multiplying by 255 (reflective bands) or subtracting 100 (thermal
  bands) and rounding to the nearest integer. Optional. Server default:
  `false`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Landsat.simpleComposite`.
