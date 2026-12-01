# Computes a cumulative cost map based on an image containing costs to traverse each pixel and an i...

Computes a cumulative cost map based on an image containing costs to
traverse each pixel and an image containing source locations. \<p\>Each
output band represents the cumulative cost over the corresponding input
cost band.

## Usage

``` r
gee_image_cumulative_cost(cost, source, max_distance, geodetic_distance = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- cost:

  (`Image<unknown bands>`) An image representing the cost to traverse
  each pixel. Masked pixels can't be traversed. When comparing pixel
  traversal costs, we use band-wise dictionary ordering. Ancillary cost
  bands are only considered when paths over primary bands are equal
  cost.

- source:

  (`Image<unknown bands>`) A single-band image representing the sources.
  A pixel value different from 0 defines a source pixel.

- max_distance:

  (`Float`) Maximum distance for computation, in meters.

- geodetic_distance:

  (`Boolean`) If true, geodetic distance along the curved surface is
  used, assuming a spherical Earth of radius 6378137.0. If false,
  Euclidean distance in the 2D plane of the map projection is used
  (faster, but less accurate). Optional. Server default: `true`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.cumulativeCost`.
