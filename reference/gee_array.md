# Returns an array with the given coordinates

Returns an array with the given coordinates.

## Usage

``` r
gee_array(values, pixel_type = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- values:

  (`Object`) An existing array to cast, or a number/list of
  numbers/nested list of numbers of any depth to create an array from.
  For nested lists, all inner arrays at the same depth must have the
  same length and numbers may only be present at the deepest level.

- pixel_type:

  (`PixelType`) The type of each number in the values argument. If the
  pixel type is not provided, it will be inferred from the numbers in
  'values'. If there aren't any numbers in 'values', this type must be
  provided. Optional.

## Value

A lazy Earth Engine object of type `Array`.

## Details

Calls the Earth Engine algorithm `Array`.
