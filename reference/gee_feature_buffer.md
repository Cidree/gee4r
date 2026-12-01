# Returns the input buffered by a given distance

Returns the input buffered by a given distance. If the distance is
positive, the geometry is expanded, and if the distance is negative, the
geometry is contracted.

## Usage

``` r
gee_feature_buffer(feature, distance, max_error = NULL, proj = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- feature:

  (`Element`) The feature the geometry of which is being buffered.

- distance:

  (`Float`) The distance of the buffering, which may be negative. If no
  projection is specified, the unit is meters. Otherwise the unit is in
  the coordinate system of the projection.

- max_error:

  (`ErrorMargin`) The maximum amount of error tolerated when
  approximating the buffering circle and performing any necessary
  reprojection. If unspecified, defaults to 1% of the distance.
  Optional.

- proj:

  (`Projection`) If specified, the buffering will be performed in this
  projection and the distance will be interpreted as units of the
  coordinate system of this projection. Otherwise the distance is
  interpreted as meters and the buffering is performed in a spherical
  coordinate system. Optional.

## Value

A lazy Earth Engine object of type `Feature`.

## Details

Calls the Earth Engine algorithm `Feature.buffer`.
