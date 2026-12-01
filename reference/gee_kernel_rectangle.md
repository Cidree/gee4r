# Generates a rectangular-shaped kernel

Generates a rectangular-shaped kernel.

## Usage

``` r
gee_kernel_rectangle(
  x_radius,
  y_radius,
  units = NULL,
  normalize = NULL,
  magnitude = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- x_radius:

  (`Float`) The horizontal radius of the kernel to generate.

- y_radius:

  (`Float`) The vertical radius of the kernel to generate.

- units:

  (`String`) The system of measurement for the kernel ("pixels" or
  "meters"). If the kernel is specified in meters, it will resize when
  the zoom-level is changed. Optional. Server default: `"pixels"`.

- normalize:

  (`Boolean`) Normalize the kernel values to sum to 1. Optional. Server
  default: `true`.

- magnitude:

  (`Float`) Scale each value by this amount. Optional. Server default:
  `1`.

## Value

A lazy Earth Engine object of type `Kernel`.

## Details

Calls the Earth Engine algorithm `Kernel.rectangle`.
