# Returns a PixelType of the given precision with the given limits per element, and an optional dim...

Returns a PixelType of the given precision with the given limits per
element, and an optional dimensionality.

## Usage

``` r
gee_pixel_type(
  precision,
  min_value = NULL,
  max_value = NULL,
  dimensions = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- precision:

  (`Object`) The pixel precision, one of 'int', 'float', or 'double'.

- min_value:

  (`Number`) The minimum value of pixels of this type. If precision is
  'float' or 'double', this can be null, signifying negative infinity.
  Optional.

- max_value:

  (`Number`) The maximum value of pixels of this type. If precision is
  'float' or 'double', this can be null, signifying positive infinity.
  Optional.

- dimensions:

  (`Integer`) The number of dimensions in which pixels of this type can
  vary; 0 is a scalar, 1 is a vector, 2 is a matrix, etc. Optional.
  Server default: `0`.

## Value

A lazy Earth Engine object of type `PixelType`.

## Details

Calls the Earth Engine algorithm `PixelType`.
