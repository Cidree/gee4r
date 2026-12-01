# Generates a 3x3 Prewitt's Compass edge-detection kernel

Generates a 3x3 Prewitt's Compass edge-detection kernel.

## Usage

``` r
gee_kernel_compass(magnitude = NULL, normalize = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- magnitude:

  (`Float`) Scale each value by this amount. Optional. Server default:
  `1`.

- normalize:

  (`Boolean`) Normalize the kernel values to sum to 1. Optional. Server
  default: `false`.

## Value

A lazy Earth Engine object of type `Kernel`.

## Details

Calls the Earth Engine algorithm `Kernel.compass`.
