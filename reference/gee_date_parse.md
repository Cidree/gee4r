# Parse a date string, given a string describing its format

Parse a date string, given a string describing its format.

## Usage

``` r
gee_date_parse(format, date, time_zone = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- format:

  (`String`) A pattern, as described at
  https://joda-time.sourceforge.net/apidocs/org/joda/time/format/DateTimeFormat.html.

- date:

  (`String`) A string matching the given pattern.

- time_zone:

  (`String`) The time zone (e.g., 'America/Los_Angeles'); defaults to
  UTC. Optional.

## Value

A lazy Earth Engine object of type `Date`.

## Details

Calls the Earth Engine algorithm `Date.parse`.
