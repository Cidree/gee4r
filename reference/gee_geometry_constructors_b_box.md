# Constructs a rectangle whose edges are lines of latitude and longitude

Constructs a rectangle whose edges are lines of latitude and longitude.
\<p\>The result is a planar WGS84 rectangle. \<p\>If (east - west) ≥ 360
then the longitude range will be normalized to -180 to +180; otherwise
they will be treated as designating points on a circle (e.g., east may
be numerically less than west).

## Usage

``` r
gee_geometry_constructors_b_box(west, south, east, north)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- west:

  (`Float`) The westernmost enclosed longitude. Will be adjusted to lie
  in the range -180 to 180.

- south:

  (`Float`) The southernmost enclosed latitude. If less than -90 (south
  pole), will be treated as -90.

- east:

  (`Float`) The easternmost enclosed longitude.

- north:

  (`Float`) The northernmost enclosed latitude. If greater than +90
  (north pole), will be treated as +90.

## Value

A lazy Earth Engine object of type `Geometry`.

## Details

Calls the Earth Engine algorithm `GeometryConstructors.BBox`.
