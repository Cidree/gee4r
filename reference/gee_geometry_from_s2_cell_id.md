# Constructs the Polygon corresponding to an S2 cell id

Constructs the Polygon corresponding to an S2 cell id.

## Usage

``` r
gee_geometry_from_s2_cell_id(cell_id)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- cell_id:

  (`Long`) The S2 cell id as 64 bit integer. From Javascript, which does
  not support integers larger than 53 bits, use fromS2CellToken instead.

## Value

A lazy Earth Engine object of type `Geometry`.

## Details

Calls the Earth Engine algorithm `Geometry.fromS2CellId`.
