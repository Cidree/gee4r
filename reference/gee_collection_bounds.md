# Constructs a bounding box around the geometries in a collection

Constructs a bounding box around the geometries in a collection.

## Usage

``` r
gee_collection_bounds(collection, max_error = NULL, proj = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- collection:

  (`FeatureCollection`) The collection whose bounds will be constructed.

- max_error:

  (`ErrorMargin`) The maximum amount of error tolerated when performing
  any necessary reprojection. Optional. Server default:
  `{"type":"ErrorMargin","unit":"meters","value":0}`.

- proj:

  (`Projection`) If specified, the result will be in this projection.
  Otherwise it will be in EPSG:4326. Optional. Server default:
  `{"type":"Projection","crs":"EPSG:4326","transform":[1,0,0,0,1,0]}`.

## Value

A lazy Earth Engine object of type `Geometry`.

## Details

Calls the Earth Engine algorithm `Collection.bounds`.
