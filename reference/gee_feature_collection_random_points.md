# Generates points that are uniformly random in the given geometry

Generates points that are uniformly random in the given geometry. If the
geometry is two-dimensional (polygon or multi-polygon) then the returned
points are uniformly distributed on the given region of the sphere. If
the geometry is one-dimensional (linestrings), the returned points are
interpolated uniformly along the geometry's edges. If the geometry has
dimension zero (points), the returned points are sampled uniformly from
the input points. If a multi-geometry of mixed dimension is given,
points are sampled from the component geometries with the highest
dimension.

## Usage

``` r
gee_feature_collection_random_points(
  region,
  points = NULL,
  seed = NULL,
  max_error = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- region:

  (`Geometry`) The region to generate points for.

- points:

  (`Integer`) The number of points to generate. Optional. Server
  default: `1000`.

- seed:

  (`Long`) A seed for the random number generator. Optional. Server
  default: `0`.

- max_error:

  (`ErrorMargin`) The maximum amount of error tolerated when performing
  any necessary reprojection. Optional. Server default:
  `{"type":"ErrorMargin","unit":"meters","value":100}`.

## Value

A lazy Earth Engine object of type `FeatureCollection`.

## Details

Calls the Earth Engine algorithm `FeatureCollection.randomPoints`.
