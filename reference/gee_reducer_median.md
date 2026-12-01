# Create a reducer that will compute the median of the inputs

Create a reducer that will compute the median of the inputs. For small
numbers of inputs (up to maxRaw) the median will be computed directly;
for larger numbers of inputs the median will be derived from a
histogram.

## Usage

``` r
gee_reducer_median(max_buckets = NULL, min_bucket_width = NULL, max_raw = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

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

Calls the Earth Engine algorithm `Reducer.median`.
