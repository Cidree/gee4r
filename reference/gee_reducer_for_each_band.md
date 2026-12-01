# Creates a Reducer by combining a copy of the given reducer for each band in the given image using...

Creates a Reducer by combining a copy of the given reducer for each band
in the given image using the band names as output names.

## Usage

``` r
gee_reducer_for_each_band(reducer, image)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- reducer:

  (`Reducer`)

- image:

  (`Image<unknown bands>`)

## Value

A lazy Earth Engine object of type `Reducer`.

## Details

Calls the Earth Engine algorithm `Reducer.forEachBand`.
