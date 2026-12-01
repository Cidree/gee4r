# Creates a Kernel

Creates a Kernel.

## Usage

``` r
gee_kernel_rotate(kernel, rotations)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- kernel:

  (`Kernel`) The kernel to be rotated.

- rotations:

  (`Integer`) Number of 90 degree rotations to make. Negative numbers
  rotate counterclockwise.

## Value

A lazy Earth Engine object of type `Kernel`.

## Details

Calls the Earth Engine algorithm `Kernel.rotate`.
