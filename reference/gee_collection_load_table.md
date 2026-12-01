# Returns a Collection of features from a specified table

Returns a Collection of features from a specified table.

## Usage

``` r
gee_collection_load_table(table_id, geometry_column = NULL, version = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- table_id:

  (`String`) The asset ID of the table to load.

- geometry_column:

  (`String`) The name of the column to use as the main feature geometry.
  Not used if tableId is an asset ID. Optional.

- version:

  (`Long`) The version of the asset. -1 signifies the latest version.
  Ignored unless tableId is an asset ID. Optional. Server default: `-1`.

## Value

A lazy Earth Engine object of type `FeatureCollection`.

## Details

Calls the Earth Engine algorithm `Collection.loadTable`.
