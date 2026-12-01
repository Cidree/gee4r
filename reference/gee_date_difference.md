# Returns the difference between two Dates in the specified units; the result is floating-point and...

Returns the difference between two Dates in the specified units; the
result is floating-point and based on the average length of the unit.

## Usage

``` r
gee_date_difference(date, start, unit)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- date:

  (`Date`)

- start:

  (`Date`)

- unit:

  (`String`) One of 'year', 'month', 'week', 'day', 'hour', 'minute', or
  'second'.

## Value

A lazy Earth Engine object of type `Float`.

## Details

Calls the Earth Engine algorithm `Date.difference`.
