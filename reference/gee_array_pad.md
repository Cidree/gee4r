# Pad an array to a given length

Pad an array to a given length. The pad value will be repeatedly
appended to the array to extend it to given length along each axis. If
the array is already as large or larger than a given length, it will
remain unchanged along that axis.

## Usage

``` r
gee_array_pad(array, lengths, pad = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- array:

  (`Array`) Array to pad.

- lengths:

  (`List<Integer>`) A list of new lengths for each axis.

- pad:

  (`Number`) The value with which to pad the array. Optional. Server
  default: `0`.

## Value

A lazy Earth Engine object of type `Array`.

## Details

Calls the Earth Engine algorithm `Array.pad`.
