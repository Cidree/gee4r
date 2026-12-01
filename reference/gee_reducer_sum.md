# Returns a Reducer that computes the (weighted) sum of its inputs

Returns a Reducer that computes the (weighted) sum of its inputs. Where
applicable, the output name is "sum".

## Usage

``` r
gee_reducer_sum()
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Value

A lazy Earth Engine object of type `Reducer`.

## Details

Calls the Earth Engine algorithm `Reducer.sum`.
