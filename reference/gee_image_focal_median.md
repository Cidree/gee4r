# Applies a morphological reducer() filter to each band of an image using a named or custom kernel

Applies a morphological reducer() filter to each band of an image using
a named or custom kernel.

## Usage

``` r
gee_image_focal_median(
  image,
  radius = NULL,
  kernel_type = NULL,
  units = NULL,
  iterations = NULL,
  kernel = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The image to which to apply the operations.

- radius:

  (`Float`) The radius of the kernel to use. Optional. Server default:
  `1.5`.

- kernel_type:

  (`String`) The type of kernel to use. Options include: 'circle',
  'square', 'cross', 'plus', 'octagon', and 'diamond'. Optional. Server
  default: `"circle"`.

- units:

  (`String`) If a kernel is not specified, this determines whether the
  kernel is in meters or pixels. Optional. Server default: `"pixels"`.

- iterations:

  (`Integer`) The number of times to apply the given kernel. Optional.
  Server default: `1`.

- kernel:

  (`Kernel`) A custom kernel. If used, kernelType and radius are
  ignored. Optional.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.focalMedian`.
