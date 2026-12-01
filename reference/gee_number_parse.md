# Convert a string to a number

Convert a string to a number.

## Usage

``` r
gee_number_parse(input, radix = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- input:

  (`String`) The string to convert to a number.

- radix:

  (`Integer`) An integer representing the base number system from which
  to convert. If input is not an integer, radix must equal 10 or not be
  specified. Optional. Server default: `10`.

## Value

A lazy Earth Engine object of type `Number`.

## Details

Calls the Earth Engine algorithm `Number.parse`.
