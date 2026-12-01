# Accumulates elements of each array pixel along the given axis, by setting each element of the res...

Accumulates elements of each array pixel along the given axis, by
setting each element of the result array pixel to the reduction of
elements in that pixel along the given axis, up to and including the
current position on the axis. May be used to make a cumulative sum, a
monotonically increasing sequence, etc.

## Usage

``` r
gee_image_array_accum(input, axis, reducer = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- input:

  (`Image<unknown bands>`) Input image.

- axis:

  (`Integer`) Axis along which to perform the cumulative sum.

- reducer:

  (`Reducer`) Reducer to accumulate values. Default is SUM, to produce
  the cumulative sum of each vector along the given axis. Optional.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.arrayAccum`.
