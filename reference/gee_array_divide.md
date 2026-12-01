# On an element-wise basis, divides the first value by the second, returning 0 for division by 0

On an element-wise basis, divides the first value by the second,
returning 0 for division by 0.

## Usage

``` r
gee_array_divide(left, right)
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

Calls the Earth Engine algorithm `Array.divide`.
