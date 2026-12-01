# Returns this date's elapsed fraction of the specified unit (between 0 and 1)

Returns this date's elapsed fraction of the specified unit (between 0
and 1).

## Usage

``` r
gee_date_get_fraction(date, unit, time_zone = NULL)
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

A lazy Earth Engine object of type `Float`.

## Details

Calls the Earth Engine algorithm `Date.getFraction`.
