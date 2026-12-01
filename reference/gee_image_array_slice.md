# Creates a subarray by slicing out each position along the given axis from the 'start' (inclusive)...

Creates a subarray by slicing out each position along the given axis
from the 'start' (inclusive) to 'end' (exclusive) by increments of
'step'. \<p\>The result will have as many dimensions as the input, and
the same length in all directions except the slicing axis, where the
length will be the number of positions from 'start' to 'end' by 'step'
that are in range of the input array's length along 'axis'. This means
the result can be length 0 along the given axis if start=end, or if the
start or end values are entirely out of range.

## Usage

``` r
gee_image_array_slice(
  input,
  axis = NULL,
  start = NULL,
  end = NULL,
  step = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- input:

  (`Image<unknown bands>`) Input array image.

- axis:

  (`Integer`) Axis to subset. Optional. Server default: `0`.

- start:

  (`Image<unknown bands>`) The coordinate of the first slice (inclusive)
  along 'axis'. Negative numbers are used to position the start of
  slicing relative to the end of the array, where -1 starts at the last
  position on the axis, -2 starts at the next to last position, etc.
  There must be one band for start indices, or one band per 'input'
  band. If this argument is not set or masked at some pixel, then the
  slice at that pixel will start at index 0. Optional.

- end:

  (`Image<unknown bands>`) The coordinate (exclusive) at which to stop
  taking slices. By default this will be the length of the given axis.
  Negative numbers are used to position the end of slicing relative to
  the end of the array, where -1 will exclude the last position, -2 will
  exclude the last two positions, etc. There must be one band for end
  indices, or one band per 'input' band. If this argument is not set or
  masked at some pixel, then the slice at that pixel will end just after
  the last index. Optional.

- step:

  (`Integer`) The separation between slices along 'axis'; a slice will
  be taken at each whole multiple of 'step' from 'start' (inclusive) to
  'end' (exclusive). Must be positive. Optional. Server default: `1`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.arraySlice`.
