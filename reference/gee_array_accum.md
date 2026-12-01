# Accumulates elements of an array along the given axis, by setting each element of the result to t...

Accumulates elements of an array along the given axis, by setting each
element of the result to the reduction of elements along that axis up to
and including the current position. May be used to make a cumulative
sum, a monotonically increasing sequence, etc.

## Usage

``` r
gee_array_accum(array, axis, reducer = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- array:

  (`Array`) Array to accumulate.

- axis:

  (`Integer`) Axis along which to perform the accumulation.

- reducer:

  (`Reducer`) Reducer to accumulate values. Default is SUM, to produce
  the cumulative sum of each vector along the given axis. Optional.

## Value

A lazy Earth Engine object of type `Array`.

## Details

Calls the Earth Engine algorithm `Array.accum`.
