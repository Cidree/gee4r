# Calculates the regularized lower incomplete Gamma function gamma(x,a)

Calculates the regularized lower incomplete Gamma function gamma(x,a).

## Usage

``` r
gee_number_gammainc(left, right)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- left:

  (`Number`) The left-hand value.

- right:

  (`Number`) The right-hand value.

## Value

A lazy Earth Engine object of type `Number`.

## Details

Calls the Earth Engine algorithm `Number.gammainc`.
