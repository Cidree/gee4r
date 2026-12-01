# Implements the Continuous Change Detection and Classification temporal breakpoint algorithm

Implements the Continuous Change Detection and Classification temporal
breakpoint algorithm. This algorithm finds temporal breakpoints in an
image collection by iteratively fitting harmonic functions to the data.
Fit coefficients are produced for all input bands, but the bands used
for breakpoint detection can be specified with the 'breakpointBands'
argument. \<p\>For more details, see Zhu, Z. and Woodcock, C.E., 2014.
Continuous change detection and classification of land cover using all
available Landsat data. Remote sensing of Environment, 144, pp.152-171.

## Usage

``` r
gee_temporal_segmentation_ccdc(
  collection,
  breakpoint_bands = NULL,
  tmask_bands = NULL,
  min_observations = NULL,
  chi_square_probability = NULL,
  min_num_of_years_scaler = NULL,
  date_format = NULL,
  lambda = NULL,
  max_iterations = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- collection:

  (`ImageCollection`) Collection of images on which to run CCDC.

- breakpoint_bands:

  (`List<Object>`) The name or index of the bands to use for change
  detection. If unspecified, all bands are used. Optional.

- tmask_bands:

  (`List<Object>`) The name or index of the bands to use for iterative
  TMask cloud detection. These are typically the green band and the
  SWIR1 band. If unspecified, TMask is not used. If specified,
  'tmaskBands' must be included in 'breakpointBands'. Optional.

- min_observations:

  (`Integer`) The number of observations required to flag a change.
  Optional. Server default: `6`.

- chi_square_probability:

  (`Float`) The chi-square probability threshold for change detection in
  the range of \[0, 1\]. Optional. Server default: `0.99`.

- min_num_of_years_scaler:

  (`Float`) Factors of minimum number of years to apply new fitting.
  Optional. Server default: `1.33`.

- date_format:

  (`Integer`) The time representation to use during fitting: 0 = jDays,
  1 = fractional years, 2 = unix time in milliseconds. The start, end
  and break times for each temporal segment will be encoded this way.
  Optional. Server default: `0`.

- lambda:

  (`Float`) Lambda for LASSO regression fitting. If set to 0, regular
  OLS is used instead of LASSO. Optional. Server default: `20`.

- max_iterations:

  (`Integer`) Maximum number of runs for LASSO regression convergence.
  If set to 0, regular OLS is used instead of LASSO. Optional. Server
  default: `25000`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `TemporalSegmentation.Ccdc`.
