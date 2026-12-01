# Creates a unary or binary filter that passes if the left operand, a date range, contains the righ...

Creates a unary or binary filter that passes if the left operand, a date
range, contains the right operand, a date.

## Usage

``` r
gee_filter_date_range_contains(
  left_field = NULL,
  right_value = NULL,
  right_field = NULL,
  left_value = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- left_field:

  (`String`) A selector for the left operand. Should not be specified if
  leftValue is specified. Optional.

- right_value:

  (`Object`) The value of the right operand. Should not be specified if
  rightField is specified. Optional.

- right_field:

  (`String`) A selector for the right operand. Should not be specified
  if rightValue is specified. Optional.

- left_value:

  (`Object`) The value of the left operand. Should not be specified if
  leftField is specified. Optional.

## Value

A lazy Earth Engine object of type `Filter`.

## Details

Calls the Earth Engine algorithm `Filter.dateRangeContains`.
