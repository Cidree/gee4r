# On an element-wise basis, casts the input value to an unsigned 8-bit integer

On an element-wise basis, casts the input value to an unsigned 8-bit
integer.

## Usage

``` r
gee_array_to_uint8(input)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- input:

  (`Array`) The input array.

## Value

A lazy Earth Engine object of type `Array`.

## Details

Calls the Earth Engine algorithm `Array.toUint8`.
