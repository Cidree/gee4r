# Constructs a Polygon from the given coordinates

Constructs a Polygon from the given coordinates.

## Usage

``` r
gee_geometry_constructors_polygon(
  coordinates,
  crs = NULL,
  geodesic = NULL,
  max_error = NULL,
  even_odd = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- coordinates:

  (`List<Object>`) A list of LinearRings where the first is the shell
  and the rest are holes, or for a simple polygon, a list of Points or
  pairs of Numbers in x,y order.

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

- even_odd:

  (`Boolean`) If true, polygon interiors will be determined by the
  even/odd rule, where a point is inside if it crosses an odd number of
  edges to reach a point at infinity. Otherwise polygons use the
  left-inside rule, where interiors are on the left side of the shell's
  edges when walking the vertices in the given order. Optional. Server
  default: `true`.

## Value

A lazy Earth Engine object of type `Geometry`.

## Details

Calls the Earth Engine algorithm `GeometryConstructors.Polygon`.
