# Returns the length of the perimeter of the polygonal parts of the geometry of a given feature

Returns the length of the perimeter of the polygonal parts of the
geometry of a given feature. The perimeter of multi geometries is the
sum of the perimeters of their components.

## Usage

``` r
gee_feature_perimeter(feature, max_error = NULL, proj = NULL)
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

  (`Projection`) If specified, the result will be in the units of the
  coordinate system of this projection. Otherwise it will be in meters.
  Optional.

## Value

A lazy Earth Engine object of type `Float`.

## Details

Calls the Earth Engine algorithm `Feature.perimeter`.
