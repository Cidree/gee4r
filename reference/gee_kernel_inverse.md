# Returns a kernel which has each of its weights multiplicatively inverted

Returns a kernel which has each of its weights multiplicatively
inverted. Weights with a value of zero are not inverted and remain zero.

## Usage

``` r
gee_kernel_inverse(kernel)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- kernel:

  (`Kernel`) The kernel to have its entries inverted.

## Value

A lazy Earth Engine object of type `Kernel`.

## Details

Calls the Earth Engine algorithm `Kernel.inverse`.
