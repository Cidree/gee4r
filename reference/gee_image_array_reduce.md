# Reduces elements of each array pixel

Reduces elements of each array pixel.

## Usage

``` r
gee_image_array_reduce(input, reducer, axes, field_axis = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- input:

  (`Image<unknown bands>`) Input image.

- reducer:

  (`Reducer`) The reducer to apply.

- axes:

  (`List<Integer>`) The list of array axes to reduce in each pixel. The
  output will have a length of 1 in all these axes.

- field_axis:

  (`Integer`) The axis for the reducer's input and output fields. Only
  required if the reducer has multiple inputs or outputs. Optional.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.arrayReduce`.
