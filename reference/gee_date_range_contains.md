# Returns true if the given Date or DateRange is within this DateRange

Returns true if the given Date or DateRange is within this DateRange.

## Usage

``` r
gee_date_range_contains(date_range, other)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- date_range:

  (`DateRange`)

- other:

  (`Object`)

## Value

A lazy Earth Engine object of type `Boolean`.

## Details

Calls the Earth Engine algorithm `DateRange.contains`.
