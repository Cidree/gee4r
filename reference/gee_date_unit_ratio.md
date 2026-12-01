# Returns the ratio of the length of one unit to the length of another, e.g., unitRatio('day', 'min...

Returns the ratio of the length of one unit to the length of another,
e.g., unitRatio('day', 'minute') returns 1440. Valid units are 'year',
'month', 'week', 'day', 'hour', 'minute', and 'second'.

## Usage

``` r
gee_date_unit_ratio(numerator, denominator)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- numerator:

  (`String`)

- denominator:

  (`String`)

## Value

A lazy Earth Engine object of type `Float`.

## Details

Calls the Earth Engine algorithm `Date.unitRatio`.
