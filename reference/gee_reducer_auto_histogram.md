# Create a reducer that will compute a histogram of the inputs

Create a reducer that will compute a histogram of the inputs. The output
is a Nx2 array of the lower bucket bounds and the counts (or cumulative
counts) of each bucket and is suitable for use per-pixel.

## Usage

``` r
gee_reducer_auto_histogram(
  max_buckets = NULL,
  min_bucket_width = NULL,
  max_raw = NULL,
  cumulative = NULL
)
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

- cumulative:

  (`Boolean`) Optional. Server default: `false`.

## Value

A lazy Earth Engine object of type `Reducer`.

## Details

Calls the Earth Engine algorithm `Reducer.autoHistogram`.
