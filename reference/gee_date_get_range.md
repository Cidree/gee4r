# Returns a DateRange covering the unit of the specified type that contains this date, e.g., Date('...

Returns a DateRange covering the unit of the specified type that
contains this date, e.g., Date('2013-3-15').getRange('year') returns
DateRange('2013-1-1', '2014-1-1').

## Usage

``` r
gee_date_get_range(date, unit, time_zone = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- date:

  (`Date`)

- unit:

  (`String`) One of 'year', 'month', 'week', 'day', 'hour', 'minute', or
  'second'.

- time_zone:

  (`String`) The time zone (e.g., 'America/Los_Angeles'); defaults to
  UTC. Optional.

## Value

A lazy Earth Engine object of type `DateRange`.

## Details

Calls the Earth Engine algorithm `Date.getRange`.
