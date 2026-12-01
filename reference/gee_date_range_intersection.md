# Returns a DateRange that contains all points in the intersection of this DateRange and another

Returns a DateRange that contains all points in the intersection of this
DateRange and another.

## Usage

``` r
gee_date_range_intersection(date_range, other)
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

A lazy Earth Engine object of type `DateRange`.

## Details

Calls the Earth Engine algorithm `DateRange.intersection`.
