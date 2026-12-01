# Creates a dictionary of Histogram Error Ring Statistic (HERS) descriptor arrays from square array...

Creates a dictionary of Histogram Error Ring Statistic (HERS) descriptor
arrays from square array properties of an element. The HERS radius is
taken to be the array's (side_length - 1) / 2.

## Usage

``` r
gee_feature_hers_descriptor(
  element,
  selectors = NULL,
  buckets = NULL,
  peak_width_scale = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- element:

  (`Element`) The element with array properties.

- selectors:

  (`List<String>`) The array properties for which descriptors will be
  created. Selected array properties must be square, floating point
  arrays. Defaults to all array properties. Optional.

- buckets:

  (`Integer`) The number of HERS buckets. Defaults to 100. Optional.
  Server default: `100`.

- peak_width_scale:

  (`Float`) The HERS peak width scale. Defaults to 1.0. Optional. Server
  default: `1`.

## Value

A lazy Earth Engine object of type `Dictionary`.

## Details

Calls the Earth Engine algorithm `Feature.hersDescriptor`.
