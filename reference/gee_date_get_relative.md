# Returns the specified (0-based) unit of this date relative to a larger unit, e.g., getRelative('d...

Returns the specified (0-based) unit of this date relative to a larger
unit, e.g., getRelative('day', 'year') returns a value between 0 and
365.

## Usage

``` r
gee_date_get_relative(date, unit, in_unit, time_zone = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- date:

  (`Date`)

- unit:

  (`String`) One of 'month', 'week', 'day', 'hour', 'minute', or
  'second'.

- in_unit:

  (`String`) One of 'year', 'month', 'week', 'day', 'hour', or 'minute'.

- time_zone:

  (`String`) The time zone (e.g., 'America/Los_Angeles'); defaults to
  UTC. Optional.

## Value

A lazy Earth Engine object of type `Long`.

## Details

Calls the Earth Engine algorithm `Date.getRelative`.
