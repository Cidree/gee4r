# Produces a DOUBLE image where each pixel is the distance in meters from the pixel center to the n...

Produces a DOUBLE image where each pixel is the distance in meters from
the pixel center to the nearest Point, LineString, or polygonal boundary
in the collection. \<p\>Note distance is also measured within interiors
of polygons. Pixels that are not within 'searchRadius' meters of a
geometry will be masked out. \<p\>Distances are computed on a sphere, so
there is a small error proportional to the latitude difference between
each pixel and the nearest geometry.

## Usage

``` r
gee_collection_distance(features, search_radius = NULL, max_error = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- features:

  (`FeatureCollection`) Feature collection from which to get features
  used to compute pixel distances.

- search_radius:

  (`Float`) Maximum distance in meters from each pixel to look for
  edges. Pixels will be masked unless there are edges within this
  distance. Optional. Server default: `100000`.

- max_error:

  (`Float`) Maximum reprojection error in meters, only used if the input
  polylines require reprojection. If '0' is provided, then this
  operation will fail if projection is required. Optional. Server
  default: `100`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Collection.distance`.
