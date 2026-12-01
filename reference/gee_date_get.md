# Returns the specified unit of this date

Returns the specified unit of this date.

## Usage

``` r
gee_date_get(date, unit, time_zone = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- date:

  (`Date`)

- unit:

  (`String`) One of 'year', 'month' (returns 1-12), 'week' (1-53), 'day'
  (1-31), 'hour' (0-23), 'minute' (0-59), or 'second' (0-59).

- time_zone:

  (`String`) The time zone (e.g., 'America/Los_Angeles'); defaults to
  UTC. Optional.

## Value

A lazy Earth Engine object of type `Long`.

## Details

Calls the Earth Engine algorithm `Date.get`.
