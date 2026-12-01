# Returns a filter that passes if the provided filter fails

Returns a filter that passes if the provided filter fails.

## Usage

``` r
gee_filter_not(filter)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- filter:

  (`Filter`) The filter to negate.

## Value

A lazy Earth Engine object of type `Filter`.

## Details

Calls the Earth Engine algorithm `Filter.not`.
