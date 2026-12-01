# Extracts a stratified random sample of points from an image

Extracts a stratified random sample of points from an image. Extracts
the specified number of samples for each distinct value discovered
within the 'classBand'. Returns a FeatureCollection of 1 Feature per
extracted point, with each feature having 1 property per band in the
input image. If there are fewer than the specified number of samples
available for a given class value, then all of the points for that class
will be included. Requires that the classBand contain integer values.

## Usage

``` r
gee_image_stratified_sample(
  image,
  num_points,
  class_band = NULL,
  region = NULL,
  scale = NULL,
  projection = NULL,
  seed = NULL,
  class_values = NULL,
  class_points = NULL,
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

- num_points:

  (`Integer`) The default number of points to sample in each class. Can
  be overridden for specific classes using the 'classValues' and
  'classPoints' properties.

- class_band:

  (`String`) The name of the band containing the classes to use for
  stratification. If unspecified, the first band of the input image is
  used. Optional.

- region:

  (`Geometry`) The region to sample from. If unspecified, the input
  image's whole footprint is used. Optional.

- scale:

  (`Float`) A nominal scale in meters of the projection to sample in.
  Defaults to the scale of the first band of the input image. Optional.

- projection:

  (`Projection`) The projection in which to sample. If unspecified, the
  projection of the input image's first band is used. If specified in
  addition to scale, rescaled to the specified scale. Optional.

- seed:

  (`Integer`) A randomization seed to use for subsampling. Optional.
  Server default: `0`.

- class_values:

  (`List<Integer>`) A list of class values for which to override the
  numPoints parameter. Must be the same size as classPoints or null.
  Optional.

- class_points:

  (`List<Integer>`) A list of the per-class maximum number of pixels to
  sample for each class in the classValues list. Must be the same size
  as classValues or null. Optional.

- drop_nulls:

  (`Boolean`) Skip pixels in which any band is masked. Optional. Server
  default: `true`.

- tile_scale:

  (`Float`) A scaling factor used to reduce aggregation tile size; using
  a larger tileScale (e.g., 2 or 4) may enable computations that run out
  of memory with the default. Optional. Server default: `1`.

- geometries:

  (`Boolean`) If true, the results will include a geometry per sampled
  pixel. Otherwise, geometries will be omitted (saving memory).
  Optional. Server default: `false`.

## Value

A lazy Earth Engine object of type `FeatureCollection`.

## Details

Calls the Earth Engine algorithm `Image.stratifiedSample`.
