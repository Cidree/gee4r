# Returns true if this DateRange contains no dates (i.e

Returns true if this DateRange contains no dates (i.e. start \>= end).

## Usage

``` r
gee_date_range_is_empty(date_range)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- date_range:

  (`DateRange`)

## Value

A lazy Earth Engine object of type `Boolean`.

## Details

Calls the Earth Engine algorithm `DateRange.isEmpty`.
