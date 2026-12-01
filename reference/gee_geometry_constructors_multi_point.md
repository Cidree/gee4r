# Constructs a MultiPoint from the given coordinates

Constructs a MultiPoint from the given coordinates.

## Usage

``` r
gee_geometry_constructors_multi_point(coordinates, crs = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- coordinates:

  (`List<Object>`) The list of Points or pairs of Numbers in x,y order.

- crs:

  (`Projection`) The coordinate reference system of the coordinates. The
  default is the projection of the inputs, where Numbers are assumed to
  be EPSG:4326. Optional.

## Value

A lazy Earth Engine object of type `Geometry`.

## Details

Calls the Earth Engine algorithm `GeometryConstructors.MultiPoint`.
