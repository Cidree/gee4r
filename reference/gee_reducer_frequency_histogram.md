# Returns a Reducer that returns a (weighted) frequency table of its inputs

Returns a Reducer that returns a (weighted) frequency table of its
inputs. Where applicable, the output name is "histogram".

## Usage

``` r
gee_reducer_frequency_histogram()
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Value

A lazy Earth Engine object of type `Reducer`.

## Details

Calls the Earth Engine algorithm `Reducer.frequencyHistogram`.
