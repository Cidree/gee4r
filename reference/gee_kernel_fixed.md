# Creates a Kernel

Creates a Kernel.

## Usage

``` r
gee_kernel_fixed(
  width = NULL,
  height = NULL,
  weights,
  x = NULL,
  y = NULL,
  normalize = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- width:

  (`Integer`) The width of the kernel in pixels. Optional. Server
  default: `-1`.

- height:

  (`Integer`) The height of the kernel in pixels. Optional. Server
  default: `-1`.

- weights:

  (`List<List<Object>>`) A 2-D list of \[height\] x \[width\] values to
  use as the weights of the kernel.

- x:

  (`Integer`) The location of the focus, as an offset from the left.
  Optional. Server default: `-1`.

- y:

  (`Integer`) The location of the focus, as an offset from the top.
  Optional. Server default: `-1`.

- normalize:

  (`Boolean`) Normalize the kernel values to sum to 1. Optional. Server
  default: `false`.

## Value

A lazy Earth Engine object of type `Kernel`.

## Details

Calls the Earth Engine algorithm `Kernel.fixed`.
