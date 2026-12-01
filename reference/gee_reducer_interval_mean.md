# Creates a Reducer to compute the mean of all inputs in the specified percentile range

Creates a Reducer to compute the mean of all inputs in the specified
percentile range. For small numbers of inputs (up to maxRaw) the mean
will be computed directly; for larger numbers of inputs the mean will be
derived from a histogram.

## Usage

``` r
gee_reducer_interval_mean(
  min_percentile,
  max_percentile,
  max_buckets = NULL,
  min_bucket_width = NULL,
  max_raw = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- min_percentile:

  (`Float`) The lower bound of the percentile range.

- max_percentile:

  (`Float`) The upper bound of the percentile range.

- max_buckets:

  (`Integer`) The maximum number of buckets to use when building a
  histogram; will be rounded up to a power of 2. Optional.

- min_bucket_width:

  (`Float`) The minimum histogram bucket width, or null to allow any
  power of 2. Optional.

- max_raw:

  (`Integer`) The number of values to accumulate before building the
  initial histogram. Optional.

## Value

A lazy Earth Engine object of type `Reducer`.

## Details

Calls the Earth Engine algorithm `Reducer.intervalMean`.
