# Convert an image to a feature collection by reducing homogeneous regions

Convert an image to a feature collection by reducing homogeneous
regions. \<p\>Given an image containing a band of labeled segments and
zero or more additional bands, runs a reducer over the pixels in each
segment producing a feature per segment. \<p\>Either the reducer must
have one fewer inputs than the image has bands, or it must have a single
input and will be repeated for each band.

## Usage

``` r
gee_image_reduce_to_vectors(
  image,
  reducer = NULL,
  geometry = NULL,
  scale = NULL,
  geometry_type = NULL,
  eight_connected = NULL,
  label_property = NULL,
  crs = NULL,
  crs_transform = NULL,
  best_effort = NULL,
  max_pixels = NULL,
  tile_scale = NULL,
  geometry_in_native_projection = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The input image. The first band is expected
  to be an integer type; adjacent pixels will be in the same segment if
  they have the same value in this band.

- reducer:

  (`Reducer`) The reducer to apply. Its inputs will be taken from the
  image's bands after dropping the first band. Defaults to
  Reducer.countEvery(). Optional.

- geometry:

  (`Geometry`) The region over which to reduce data. Defaults to the
  footprint of the image's first band. Optional.

- scale:

  (`Float`) A nominal scale in meters of the projection to work in.
  Optional.

- geometry_type:

  (`String`) How to choose the geometry of each generated feature; one
  of 'polygon' (a polygon enclosing the pixels in the segment), 'bb' (a
  rectangle bounding the pixels), or 'centroid' (the centroid of the
  pixels). Optional. Server default: `"polygon"`.

- eight_connected:

  (`Boolean`) If true, diagonally-connected pixels are considered
  adjacent; otherwise only pixels that share an edge are. Optional.
  Server default: `true`.

- label_property:

  (`String`) If non-null, the value of the first band will be saved as
  the specified property of each feature. Optional. Server default:
  `"label"`.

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

  (`Float`) A scaling factor used to reduce aggregation tile size; using
  a larger tileScale (e.g., 2 or 4) may enable computations that run out
  of memory with the default. Optional. Server default: `1`.

- geometry_in_native_projection:

  (`Boolean`) Create geometries in the pixel projection, rather than
  EPSG:4326. Optional. Server default: `false`.

## Value

A lazy Earth Engine object of type `FeatureCollection`.

## Details

Calls the Earth Engine algorithm `Image.reduceToVectors`.
