# Returns a filter that passes if the value of the selected field is in the specified range (inclus...

Returns a filter that passes if the value of the selected field is in
the specified range (inclusive).

## Usage

``` r
gee_filter_range_contains(field, min_value, max_value)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- field:

  (`String`) A selector for the property being tested.

- min_value:

  (`Object`) The lower bound of the range.

- max_value:

  (`Object`) The upper bound of the range.

## Value

A lazy Earth Engine object of type `Filter`.

## Details

Calls the Earth Engine algorithm `Filter.rangeContains`.
