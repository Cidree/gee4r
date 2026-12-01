# Converts LineString, MultiLineString, and LinearRing geometries into a MultiLineString by cutting...

Converts LineString, MultiLineString, and LinearRing geometries into a
MultiLineString by cutting them into parts no longer than the given
distance along their length. All other geometry types will be converted
to an empty MultiLineString.

## Usage

``` r
gee_feature_cut_lines(feature, distances, max_error = NULL, proj = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- feature:

  (`Element`) Cuts the lines of this feature's default geometry.

- distances:

  (`List<Float>`) Distances along each LineString to cut the line into
  separate pieces, measured in units of the given proj, or meters if
  proj is unspecified.

- max_error:

  (`ErrorMargin`) The maximum amount of error tolerated when performing
  any necessary reprojection. Optional.

- proj:

  (`Projection`) Projection of the result and distance measurements, or
  EPSG:4326 if unspecified. Optional.

## Value

A lazy Earth Engine object of type `Feature`.

## Details

Calls the Earth Engine algorithm `Feature.cutLines`.
