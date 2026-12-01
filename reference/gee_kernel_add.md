# Adds two kernels (pointwise) after aligning their centers

Adds two kernels (pointwise) after aligning their centers.

## Usage

``` r
gee_kernel_add(kernel1, kernel2, normalize = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- kernel1:

  (`Kernel`) The first kernel.

- kernel2:

  (`Kernel`) The second kernel.

- normalize:

  (`Boolean`) Normalize the kernel. Optional. Server default: `false`.

## Value

A lazy Earth Engine object of type `Kernel`.

## Details

Calls the Earth Engine algorithm `Kernel.add`.
