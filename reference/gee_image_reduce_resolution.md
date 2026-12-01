# Enables reprojection using the given reducer to combine all input pixels corresponding to each ou...

Enables reprojection using the given reducer to combine all input pixels
corresponding to each output pixel. If the reducer has a single input,
it will be applied separately to each band of the collection; otherwise
it must have the same number of inputs as the input image has bands. The
reducer output names determine the names of the output bands: reducers
with multiple inputs will use the output names directly, reducers with a
single input and single output will preserve the input band names, and
reducers with a single input and multiple outputs will prefix the output
name with the input band name (e.g., '10_mean', '10_stdDev', '20_mean',
'20_stdDev'). Reducer input weights will be the product of the input
mask and the fraction of the output pixel covered by the input pixel.

## Usage

``` r
gee_image_reduce_resolution(
  image,
  reducer,
  best_effort = NULL,
  max_pixels = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The input image.

- reducer:

  (`Reducer`) The reducer to use for combining pixels.

- best_effort:

  (`Boolean`) If using the input at its default resolution would require
  too many pixels, start with already-reduced input pixels from a
  pyramid level that allows the operation to succeed. Optional. Server
  default: `false`.

- max_pixels:

  (`Integer`) The maximum number of input pixels to combine for each
  output pixel. Setting this too large will cause out-of-memory
  problems. Optional. Server default: `64`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.reduceResolution`.
