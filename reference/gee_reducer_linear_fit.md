# Returns a Reducer that computes the slope and offset for a (weighted) linear regression of 2 inputs

Returns a Reducer that computes the slope and offset for a (weighted)
linear regression of 2 inputs. The inputs are expected to be x data
followed by y data. Where applicable, the outputs are named: "scale",
"offset".

## Usage

``` r
gee_reducer_linear_fit()
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Value

A lazy Earth Engine object of type `Reducer`.

## Details

Calls the Earth Engine algorithm `Reducer.linearFit`.
