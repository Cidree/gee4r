# Returns a Date given year, month, day

Returns a Date given year, month, day.

## Usage

``` r
gee_date_from_ymd(year, month, day, time_zone = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- year:

  (`Integer`) The year, 2013, for example.

- month:

  (`Integer`) The month, 3, for example.

- day:

  (`Integer`) The day, 15, for example.

- time_zone:

  (`String`) The time zone (e.g., 'America/Los_Angeles'); defaults to
  UTC. Optional.

## Value

A lazy Earth Engine object of type `Date`.

## Details

Calls the Earth Engine algorithm `Date.fromYMD`.
