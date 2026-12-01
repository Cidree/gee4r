# Transforms the geometry of a feature to a specific projection

Transforms the geometry of a feature to a specific projection.

## Usage

``` r
gee_algorithms_projection_transform(
  feature,
  proj = NULL,
  max_error = NULL,
  geodesic = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- feature:

  (`Element`) The feature the geometry of which is being converted.

- proj:

  (`Projection`) The target projection. Defaults to EPSG:4326. If this
  has a geographic CRS, the edges of the geometry will be interpreted as
  geodesics. Otherwise they will be interpreted as straight lines in the
  projection. This default can be overridden by the geodesic parameter.
  Optional. Server default:
  `{"type":"Projection","crs":"EPSG:4326","transform":[1,0,0,0,1,0]}`.

- max_error:

  (`ErrorMargin`) The maximum projection error. Optional.

- geodesic:

  (`Boolean`) Whether to interpret edges as geodesics. If true, edges
  are interpreted as the shortest path on the surface of the earth. If
  false, edges are interpreted as straight lines in the projection.
  Defaults to true if the target projection is geographic, and false
  otherwise. Optional.

## Value

A lazy Earth Engine object of type `Feature`.

## Details

Calls the Earth Engine algorithm `ProjectionTransform`.
