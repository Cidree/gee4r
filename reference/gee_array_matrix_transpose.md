# Transposes two dimensions of an array

Transposes two dimensions of an array.

## Usage

``` r
gee_array_matrix_transpose(array, axis1 = NULL, axis2 = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- array:

  (`Array`) Array to transpose.

- axis1:

  (`Integer`) First axis to swap. Optional. Server default: `0`.

- axis2:

  (`Integer`) Second axis to swap. Optional. Server default: `1`.

## Value

A lazy Earth Engine object of type `Array`.

## Details

Calls the Earth Engine algorithm `Array.matrixTranspose`.
