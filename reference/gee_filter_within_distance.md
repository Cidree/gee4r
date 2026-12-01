# Creates a unary or binary filter that passes if the left geometry is within a specified distance ...

Creates a unary or binary filter that passes if the left geometry is
within a specified distance of the right geometry. If used as a join
condition, this distance is used as a join measure.

## Usage

``` r
gee_filter_within_distance(
  distance,
  left_field = NULL,
  right_value = NULL,
  right_field = NULL,
  left_value = NULL,
  max_error = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- distance:

  (`Float`) The maximum distance for which the filter will return true.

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

- max_error:

  (`ErrorMargin`) The maximum reprojection error allowed during filter
  application. Optional. Server default:
  `{"type":"ErrorMargin","unit":"meters","value":0.1}`.

## Value

A lazy Earth Engine object of type `Filter`.

## Details

Calls the Earth Engine algorithm `Filter.withinDistance`.
