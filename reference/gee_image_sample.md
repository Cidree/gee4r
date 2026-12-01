# Samples the pixels of an image, returning them as a FeatureCollection

Samples the pixels of an image, returning them as a FeatureCollection.
Each feature will have 1 property per band in the input image. Note that
the default behavior is to drop features that intersect masked pixels,
which result in null-valued properties (see dropNulls argument).

## Usage

``` r
gee_image_sample(
  image,
  region = NULL,
  scale = NULL,
  projection = NULL,
  factor = NULL,
  num_pixels = NULL,
  seed = NULL,
  drop_nulls = NULL,
  tile_scale = NULL,
  geometries = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The image to sample.

- region:

  (`Geometry`) The region to sample from. If unspecified, uses the
  image's whole footprint. Optional.

- scale:

  (`Float`) A nominal scale in meters of the projection to sample in.
  Optional.

- projection:

  (`Projection`) The projection in which to sample. If unspecified, the
  projection of the image's first band is used. If specified in addition
  to scale, rescaled to the specified scale. Optional.

- factor:

  (`Float`) A subsampling factor, within (0, 1\]. If specified,
  'numPixels' must not be specified. Defaults to no subsampling.
  Optional.

- num_pixels:

  (`Long`) The approximate number of pixels to sample. If specified,
  'factor' must not be specified. Optional.

- seed:

  (`Integer`) A randomization seed to use for subsampling. Optional.
  Server default: `0`.

- drop_nulls:

  (`Boolean`) Post filter the result to drop features that have
  null-valued properties. Optional. Server default: `true`.

- tile_scale:

  (`Float`) A scaling factor used to reduce aggregation tile size; using
  a larger tileScale (e.g., 2 or 4) may enable computations that run out
  of memory with the default. Optional. Server default: `1`.

- geometries:

  (`Boolean`) If true, adds the center of the sampled pixel as the
  geometry property of the output feature. Otherwise, geometries will be
  omitted (saving memory). Optional. Server default: `false`.

## Value

A lazy Earth Engine object of type `FeatureCollection`.

## Details

Calls the Earth Engine algorithm `Image.sample`.
