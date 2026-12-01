# Creates a unary or binary filter that passes if the left and right operands, both numbers, are wi...

Creates a unary or binary filter that passes if the left and right
operands, both numbers, are within a given maximum difference. If used
as a join condition, this numeric difference is used as a join measure.

## Usage

``` r
gee_filter_max_difference(
  difference,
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

- difference:

  (`Float`) The maximum difference for which the filter will return
  true.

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

Calls the Earth Engine algorithm `Filter.maxDifference`.
