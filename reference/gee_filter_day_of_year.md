# Returns a filter that passes if the object's timestamp falls within the given day-of-year range

Returns a filter that passes if the object's timestamp falls within the
given day-of-year range.

## Usage

``` r
gee_filter_day_of_year(start, end)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- start:

  (`Integer`) The start of the desired day range, inclusive.

- end:

  (`Integer`) The end of the desired day range, inclusive.

## Value

A lazy Earth Engine object of type `Filter`.

## Details

Calls the Earth Engine algorithm `Filter.dayOfYear`.
