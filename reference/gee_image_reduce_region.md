# Apply a reducer to all the pixels in a specific region

Apply a reducer to all the pixels in a specific region. \<p\>Either the
reducer must have the same number of inputs as the input image has
bands, or it must have a single input and will be repeated for each
band. \<p\>Returns a dictionary of the reducer's outputs.

## Usage

``` r
gee_image_reduce_region(
  image,
  reducer,
  geometry = NULL,
  scale = NULL,
  crs = NULL,
  crs_transform = NULL,
  best_effort = NULL,
  max_pixels = NULL,
  tile_scale = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The image to reduce.

- reducer:

  (`Reducer`) The reducer to apply.

- geometry:

  (`Geometry`) The region over which to reduce data. Defaults to the
  footprint of the image's first band. Optional.

- scale:

  (`Float`) A nominal scale in meters of the projection to work in.
  Optional.

- crs:

  (`Projection`) The projection to work in. If unspecified, the
  projection of the image's first band is used. If specified in addition
  to scale, rescaled to the specified scale. Optional.

- crs_transform:

  (`List<Float>`) The list of CRS transform values. This is a row-major
  ordering of the 3x2 transform matrix. This option is mutually
  exclusive with 'scale', and replaces any transform already set on the
  projection. Optional.

- best_effort:

  (`Boolean`) If the polygon would contain too many pixels at the given
  scale, compute and use a larger scale which would allow the operation
  to succeed. Optional. Server default: `false`.

- max_pixels:

  (`Long`) The maximum number of pixels to reduce. Optional. Server
  default: `10000000`.

- tile_scale:

  (`Float`) A scaling factor between 0.1 and 16 used to adjust
  aggregation tile size; setting a larger tileScale (e.g., 2 or 4) uses
  smaller tiles and may enable computations that run out of memory with
  the default. Optional. Server default: `1`.

## Value

A lazy Earth Engine object of type `Dictionary`.

## Details

Calls the Earth Engine algorithm `Image.reduceRegion`.
