# Creates a subarray by slicing out each position in an input array that is parallel to a non-zero ...

Creates a subarray by slicing out each position in an input array that
is parallel to a non-zero element of the given mask array.

## Usage

``` r
gee_array_mask(input, mask)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- input:

  (`Array`) Array to mask.

- mask:

  (`Array`) Mask array.

## Value

A lazy Earth Engine object of type `Array`.

## Details

Calls the Earth Engine algorithm `Array.mask`.
