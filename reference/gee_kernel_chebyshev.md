# Generates a distance kernel based on Chebyshev distance (greatest distance along any dimension)

Generates a distance kernel based on Chebyshev distance (greatest
distance along any dimension).

## Usage

``` r
gee_kernel_chebyshev(radius, units = NULL, normalize = NULL, magnitude = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- radius:

  (`Float`) The radius of the kernel to generate.

- units:

  (`String`) The system of measurement for the kernel ('pixels' or
  'meters'). If the kernel is specified in meters, it will resize when
  the zoom-level is changed. Optional. Server default: `"pixels"`.

- normalize:

  (`Boolean`) Normalize the kernel values to sum to 1. Optional. Server
  default: `false`.

- magnitude:

  (`Float`) Scale each value by this amount. Optional. Server default:
  `1`.

## Value

A lazy Earth Engine object of type `Kernel`.

## Details

Calls the Earth Engine algorithm `Kernel.chebyshev`.
