# On an element-wise basis, calculates the regularized lower incomplete Gamma function gamma(x,a)

On an element-wise basis, calculates the regularized lower incomplete
Gamma function gamma(x,a).

## Usage

``` r
gee_array_gammainc(left, right)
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

Calls the Earth Engine algorithm `Array.gammainc`.
