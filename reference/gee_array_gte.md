# On an element-wise basis, returns 1 if and only if the first value is greater than or equal to th...

On an element-wise basis, returns 1 if and only if the first value is
greater than or equal to the second.

## Usage

``` r
gee_array_gte(left, right)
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

Calls the Earth Engine algorithm `Array.gte`.
