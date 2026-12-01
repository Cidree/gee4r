# Test whether an object is an Earth Engine object

Test whether an object is an Earth Engine object

## Usage

``` r
is_gee(x)
```

## Arguments

- x:

  Any R object.

## Value

`TRUE` if `x` is a lazy Earth Engine object created by gee4r.

## Examples

``` r
is_gee(1)
#> [1] FALSE
is_gee(gee_number(1))
#> [1] TRUE
```
