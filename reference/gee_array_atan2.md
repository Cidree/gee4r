# On an element-wise basis, calculates the angle formed by the 2D vector \[x, y\]

On an element-wise basis, calculates the angle formed by the 2D vector
\[x, y\].

## Usage

``` r
gee_array_atan2(left, right)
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

Calls the Earth Engine algorithm `Array.atan2`.
