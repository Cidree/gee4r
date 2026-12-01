# Returns a Reducer that computes the minimum and maximum of its inputs

Returns a Reducer that computes the minimum and maximum of its inputs.
Where applicable, the outputs are named: "min", "max".

## Usage

``` r
gee_reducer_min_max()
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Value

A lazy Earth Engine object of type `Reducer`.

## Details

Calls the Earth Engine algorithm `Reducer.minMax`.
