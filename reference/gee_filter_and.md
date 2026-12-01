# Combine filters

`gee_filter_and()` keeps elements that pass all filters,
`gee_filter_or()` those that pass any of them.

## Usage

``` r
gee_filter_and(...)

gee_filter_or(...)
```

## Arguments

- ...:

  Filters, as separate arguments or as one list.

## Value

A lazy Earth Engine `Filter`.

## See also

Other filters:
[`gee_filter_bounds()`](https://cidree.github.io/gee4r/reference/gee_filter_bounds.md),
[`gee_filter_date()`](https://cidree.github.io/gee4r/reference/gee_filter_date.md),
[`gee_filters`](https://cidree.github.io/gee4r/reference/gee_filters.md)

## Examples

``` r
gee_filter_and(gee_filter_gt("cloud", 0), gee_filter_lt("cloud", 20))
#> <gee Filter>
#> Filter.and(filters = [Filter.greaterThan(leftField = "cloud", rightValue =
#>   0), Filter.lessThan(leftField = "cloud", rightValue = 20)])
```
