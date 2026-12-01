# Creates a DateRange with the given start (inclusive) and end (exclusive), which may be Dates, num...

Creates a DateRange with the given start (inclusive) and end
(exclusive), which may be Dates, numbers (interpreted as milliseconds
since 1970-01-01T00:00:00Z), or strings (such as '1996-01-01T08:00'). If
'end' is not specified, a 1-millisecond range starting at 'start' is
created.

## Usage

``` r
gee_date_range(start, end = NULL, time_zone = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- start:

  (`Object`)

- end:

  (`Object`) Optional.

- time_zone:

  (`String`) If start and/or end are provided as strings, the time zone
  in which to interpret them; defaults to UTC. Optional.

## Value

A lazy Earth Engine object of type `DateRange`.

## Details

Calls the Earth Engine algorithm `DateRange`.
