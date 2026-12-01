# Returns the list of geometries in a GeometryCollection, or a singleton list of the geometry for s...

Returns the list of geometries in a GeometryCollection, or a singleton
list of the geometry for single geometries.

## Usage

``` r
gee_geometry_geometries(geometry)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- geometry:

  (`Geometry`)

## Value

A lazy Earth Engine object of type `List`.

## Details

Calls the Earth Engine algorithm `Geometry.geometries`.
