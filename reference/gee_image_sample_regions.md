# Converts each pixel of an image (at a given scale) that intersects one or more regions to a Featu...

Converts each pixel of an image (at a given scale) that intersects one
or more regions to a Feature, returning them as a FeatureCollection.
Each output feature will have one property per band of the input image,
as well as any specified properties copied from the input feature.
\<p\>Note that geometries will be snapped to pixel centers.

## Usage

``` r
gee_image_sample_regions(
  image,
  collection,
  properties = NULL,
  scale = NULL,
  projection = NULL,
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

- collection:

  (`FeatureCollection`) The regions to sample over.

- properties:

  (`List<String>`) The list of properties to copy from each input
  feature. Defaults to all non-system properties. Optional.

- scale:

  (`Float`) A nominal scale in meters of the projection to sample in. If
  unspecified, the scale of the image's first band is used. Optional.

- projection:

  (`Projection`) The projection in which to sample. If unspecified, the
  projection of the image's first band is used. If specified in addition
  to scale, rescaled to the specified scale. Optional.

- tile_scale:

  (`Float`) A scaling factor used to reduce aggregation tile size; using
  a larger tileScale (e.g., 2 or 4) may enable computations that run out
  of memory with the default. Optional. Server default: `1`.

- geometries:

  (`Boolean`) If true, the results will include a point geometry per
  sampled pixel. Otherwise, geometries will be omitted (saving memory).
  Optional. Server default: `false`.

## Value

A lazy Earth Engine object of type `FeatureCollection`.

## Details

Calls the Earth Engine algorithm `Image.sampleRegions`.
