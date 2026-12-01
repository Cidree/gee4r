# Convert a date to string

Convert a date to string.

## Usage

``` r
gee_date_format(date, format = NULL, time_zone = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- date:

  (`Date`)

- format:

  (`String`) A pattern, as described at
  https://joda-time.sourceforge.net/apidocs/org/joda/time/format/DateTimeFormat.html;
  if omitted will use ISO standard date formatting. Optional.

- time_zone:

  (`String`) The time zone (e.g., 'America/Los_Angeles'); defaults to
  UTC. Optional.

## Value

A lazy Earth Engine object of type `String`.

## Details

Calls the Earth Engine algorithm `Date.format`.
