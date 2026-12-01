# Create a new Date by adding the specified units to the given Date

Create a new Date by adding the specified units to the given Date.

## Usage

``` r
gee_date_advance(date, delta, unit, time_zone = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- date:

  (`Date`)

- delta:

  (`Float`)

- unit:

  (`String`) One of 'year', 'month', 'week', 'day', 'hour', 'minute', or
  'second'.

- time_zone:

  (`String`) The time zone (e.g., 'America/Los_Angeles'); defaults to
  UTC. Optional.

## Value

A lazy Earth Engine object of type `Date`.

## Details

Calls the Earth Engine algorithm `Date.advance`.
