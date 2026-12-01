# Create a new Date by setting one or more of the units of the given Date to a new value

Create a new Date by setting one or more of the units of the given Date
to a new value. If a timeZone is given the new value(s) is interpreted
in that zone.

## Usage

``` r
gee_date_update(
  date,
  year = NULL,
  month = NULL,
  day = NULL,
  hour = NULL,
  minute = NULL,
  second = NULL,
  time_zone = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- date:

  (`Date`)

- year:

  (`Integer`) Optional.

- month:

  (`Integer`) Optional.

- day:

  (`Integer`) Optional.

- hour:

  (`Integer`) Optional.

- minute:

  (`Integer`) Optional.

- second:

  (`Number`) Optional.

- time_zone:

  (`String`) The time zone (e.g., 'America/Los_Angeles'); defaults to
  UTC. Optional.

## Value

A lazy Earth Engine object of type `Date`.

## Details

Calls the Earth Engine algorithm `Date.update`.
