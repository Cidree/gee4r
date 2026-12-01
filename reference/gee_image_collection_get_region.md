# Output an array of values for each \[pixel, band, image\] tuple in an ImageCollection

Output an array of values for each \[pixel, band, image\] tuple in an
ImageCollection. The output contains rows of id, lon, lat, time, and all
bands for each image that intersects each pixel in the given region.
Attempting to extract more than 1048576 values will result in an error.

## Usage

``` r
gee_image_collection_get_region(
  collection,
  geometry,
  scale = NULL,
  crs = NULL,
  crs_transform = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- collection:

  (`ImageCollection`) The image collection to extract data from.

- geometry:

  (`Geometry`) The region over which to extract data.

- scale:

  (`Float`) A nominal scale in meters of the projection to work in.
  Optional.

- crs:

  (`Projection`) The projection to work in. If unspecified, defaults to
  EPSG:4326. If specified in addition to scale, the projection is
  rescaled to the specified scale. Optional. Server default:
  `{"type":"Projection","crs":"EPSG:4326","transform":[1,0,0,0,1,0]}`.

- crs_transform:

  (`List<Float>`) The array of CRS transform values. This is a row-major
  ordering of a 3x2 affine transform. This option is mutually exclusive
  with the scale option, and will replace any transform already set on
  the given projection. Optional.

## Value

A lazy Earth Engine object of type `List`.

## Details

Calls the Earth Engine algorithm `ImageCollection.getRegion`.
