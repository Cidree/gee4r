# Returns a Reducer that computes the number of distinct inputs

Returns a Reducer that computes the number of distinct inputs. Where
applicable, the output name is "count".

## Usage

``` r
gee_reducer_count_distinct()
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Value

A lazy Earth Engine object of type `Reducer`.

## Details

Calls the Earth Engine algorithm `Reducer.countDistinct`.
