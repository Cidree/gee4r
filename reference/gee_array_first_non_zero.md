# On an element-wise basis, selects the first value if it is non-zero, and the second value otherwise

On an element-wise basis, selects the first value if it is non-zero, and
the second value otherwise.

## Usage

``` r
gee_array_first_non_zero(left, right)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- left:

  (`Array`) The left-hand value.

- right:

  (`Array`) The right-hand value.

## Value

A lazy Earth Engine object of type `Array`.

## Details

Calls the Earth Engine algorithm `Array.firstNonZero`.
