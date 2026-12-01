# Constructs the Polygon corresponding to an S2 cell id as a hex string

Constructs the Polygon corresponding to an S2 cell id as a hex string.

## Usage

``` r
gee_geometry_from_s2_cell_token(cell_token)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- cell_token:

  (`String`) The S2 cell id as a hex string. Trailing zeros are
  required, e.g., the top level face containing Antarctica is
  0xb000000000000000.

## Value

A lazy Earth Engine object of type `Geometry`.

## Details

Calls the Earth Engine algorithm `Geometry.fromS2CellToken`.
