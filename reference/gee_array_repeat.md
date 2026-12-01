# Repeats the array along the given axis

Repeats the array along the given axis. The result will have the shape
of the input, except length along the repeated axis will be multiplied
by the given number of copies.

## Usage

``` r
gee_array_repeat(array, axis = NULL, copies = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- array:

  (`Array`) Array to repeat.

- axis:

  (`Integer`) The axis along which to repeat the array. Optional. Server
  default: `0`.

- copies:

  (`Integer`) The number of copies of this array to concatenate along
  the given axis. Optional. Server default: `2`.

## Value

A lazy Earth Engine object of type `Array`.

## Details

Calls the Earth Engine algorithm `Array.repeat`.
