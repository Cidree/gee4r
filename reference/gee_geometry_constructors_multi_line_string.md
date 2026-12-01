# Constructs a MultiLineString from the given coordinates

Constructs a MultiLineString from the given coordinates.

## Usage

``` r
gee_geometry_constructors_multi_line_string(
  coordinates,
  crs = NULL,
  geodesic = NULL,
  max_error = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- coordinates:

  (`List<Object>`) The list of LineStrings, or to wrap a single
  LineString, the list of Points or pairs of Numbers in x,y order.

- crs:

  (`Projection`) The coordinate reference system of the coordinates. The
  default is the projection of the inputs, where Numbers are assumed to
  be EPSG:4326. Optional.

- geodesic:

  (`Boolean`) If false, edges are straight in the projection. If true,
  edges are curved to follow the shortest path on the surface of the
  Earth. The default is the geodesic state of the inputs, or true if the
  inputs are numbers. Optional.

- max_error:

  (`ErrorMargin`) Max error when input geometry must be reprojected to
  an explicitly requested result projection or geodesic state. Optional.

## Value

A lazy Earth Engine object of type `Geometry`.

## Details

Calls the Earth Engine algorithm `GeometryConstructors.MultiLineString`.
