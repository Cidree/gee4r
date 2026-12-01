# Apply a reducer over the area of each feature in the given collection

Apply a reducer over the area of each feature in the given collection.
\<p\>The reducer must have the same number of inputs as the input image
has bands. \<p\>Returns the input features, each augmented with the
corresponding reducer outputs.

## Usage

``` r
gee_image_reduce_regions(
  image,
  collection,
  reducer,
  scale = NULL,
  crs = NULL,
  crs_transform = NULL,
  tile_scale = NULL,
  max_pixels_per_region = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The image to reduce.

- collection:

  (`FeatureCollection`) The features to reduce over.

- reducer:

  (`Reducer`) The reducer to apply.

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
  exclusive with 'scale', and will replace any transform already set on
  the projection. Optional.

- tile_scale:

  (`Float`) A scaling factor used to reduce aggregation tile size; using
  a larger tileScale (e.g., 2 or 4) may enable computations that run out
  of memory with the default. Optional. Server default: `1`.

- max_pixels_per_region:

  (`Long`) The maximum number of pixels to reduce per region. Optional.

## Value

A lazy Earth Engine object of type `FeatureCollection`.

## Details

Calls the Earth Engine algorithm `Image.reduceRegions`.
