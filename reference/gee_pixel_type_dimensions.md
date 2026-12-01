# Returns the number of dimensions for this type

Returns the number of dimensions for this type. Will be 0 for scalar
values and \>= 1 for array values.

## Usage

``` r
gee_pixel_type_dimensions(pixel_type)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- pixel_type:

  (`PixelType`)

## Value

A lazy Earth Engine object of type `Integer`.

## Details

Calls the Earth Engine algorithm `PixelType.dimensions`.
