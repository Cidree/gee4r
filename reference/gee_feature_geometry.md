# Returns the geometry of a given feature in a given projection

Returns the geometry of a given feature in a given projection.

## Usage

``` r
gee_feature_geometry(feature, max_error = NULL, proj = NULL, geodesics = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- feature:

  (`Element`) The feature from which the geometry is taken.

- max_error:

  (`ErrorMargin`) The maximum amount of error tolerated when performing
  any necessary reprojection. Optional.

- proj:

  (`Projection`) If specified, the geometry will be in this projection.
  If unspecified, the geometry will be in its default projection.
  Optional.

- geodesics:

  (`Boolean`) If true, the geometry will have geodesic edges. If false,
  it will have edges as straight lines in the specified projection. If
  null, the edge interpretation will be the same as the original
  geometry. This argument is ignored if proj is not specified. Optional.

## Value

A lazy Earth Engine object of type `Geometry`.

## Details

Calls the Earth Engine algorithm `Feature.geometry`.
