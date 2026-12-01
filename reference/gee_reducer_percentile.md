# Create a reducer that will compute the specified percentiles, e.g

Create a reducer that will compute the specified percentiles, e.g. given
\[0, 50, 100\] will produce outputs named 'p0', 'p50', and 'p100' with
the min, median, and max respectively. For small numbers of inputs (up
to maxRaw) the percentiles will be computed directly; for larger numbers
of inputs the percentiles will be derived from a histogram.

## Usage

``` r
gee_reducer_percentile(
  percentiles,
  output_names = NULL,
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

- percentiles:

  (`List<Number>`) A list of numbers between 0 and 100.

- output_names:

  (`List<String>`) A list of names for the outputs, or null to get
  default names. Optional.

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

Calls the Earth Engine algorithm `Reducer.percentile`.
