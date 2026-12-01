# Applies the given reducer to the neighborhood around each pixel, as determined by the given kernel

Applies the given reducer to the neighborhood around each pixel, as
determined by the given kernel. If the reducer has a single input, it
will be applied separately to each band of the collection; otherwise it
must have the same number of inputs as the input image has bands.
\<p\>The reducer output names determine the names of the output bands:
\<ul\> \<li\>Reducers with multiple inputs will use the output names
directly. \<li\>Reducers with a single input will prefix the output name
with the input band name (e.g., '10_mean', '20_mean'). \</ul\>
\<p\>Reducers with weighted inputs can have the input weight based on
the input mask, the kernel value, or the smaller of those two.

## Usage

``` r
gee_image_reduce_neighborhood(
  image,
  reducer,
  kernel,
  input_weight = NULL,
  skip_masked = NULL,
  optimization = NULL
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

  (`Reducer`) The reducer to apply to pixels within the neighborhood.

- kernel:

  (`Kernel`) The kernel defining the neighborhood.

- input_weight:

  (`String`) One of 'mask', 'kernel', or 'min'. Optional. Server
  default: `"kernel"`.

- skip_masked:

  (`Boolean`) Mask output pixels if the corresponding input pixel is
  masked. Optional. Server default: `true`.

- optimization:

  (`String`) Optimization strategy. Options are 'boxcar' and 'window'.
  The 'boxcar' method is a fast method for computing count, sum or mean.
  It requires a homogeneous kernel, a single-input reducer and either
  MASK, KERNEL or no weighting. The 'window' method uses a running
  window, and has the same requirements as 'boxcar', but can use any
  single input reducer. Both methods require considerable additional
  memory. Optional.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.reduceNeighborhood`.
