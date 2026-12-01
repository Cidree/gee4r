# Selects the first value if it is non-zero, and the second value otherwise

Selects the first value if it is non-zero, and the second value
otherwise.

## Usage

``` r
gee_number_first_non_zero(left, right)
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

Calls the Earth Engine algorithm `Number.firstNonZero`.
