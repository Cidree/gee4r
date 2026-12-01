# Filter by date

Keeps elements whose `system:time_start` is in `[start, end)`.

## Usage

``` r
gee_filter_date(start, end = NULL)
```

## Arguments

- start:

  Start date (inclusive): a string such as `"2024-06-01"`, a `Date`, a
  `POSIXct`, milliseconds since the epoch, or an Earth Engine `Date`.

- end:

  Optional end date (exclusive). If missing, a 1-millisecond range
  starting at `start` is used.

## Value

A lazy Earth Engine `Filter`.

## See also

Other filters:
[`gee_filter_and()`](https://cidree.github.io/gee4r/reference/gee_filter_and.md),
[`gee_filter_bounds()`](https://cidree.github.io/gee4r/reference/gee_filter_bounds.md),
[`gee_filters`](https://cidree.github.io/gee4r/reference/gee_filters.md)

## Examples

``` r
gee_filter_date("2024-01-01", "2025-01-01")
#> <gee Filter>
#> Filter.dateRangeContains(rightField = "system:time_start", leftValue =
#>   DateRange(start = "2024-01-01", end = "2025-01-01"))
```
