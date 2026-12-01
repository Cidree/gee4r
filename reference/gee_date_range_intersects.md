# Returns true if the given DateRange has at least one point in common with this DateRange

Returns true if the given DateRange has at least one point in common
with this DateRange.

## Usage

``` r
gee_date_range_intersects(date_range, other)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- date_range:

  (`DateRange`)

- other:

  (`DateRange`)

## Value

A lazy Earth Engine object of type `Boolean`.

## Details

Calls the Earth Engine algorithm `DateRange.intersects`.
