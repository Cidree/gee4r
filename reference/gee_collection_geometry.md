# Extracts and merges the geometries of a collection

Extracts and merges the geometries of a collection. Requires that all
the geometries in the collection share the projection and edge
interpretation. Caution: providing a large or complex collection as
input can result in poor performance. Collating the geometry of
collections does not scale well; use the smallest collection that is
required to achieve the desired outcome. Note: If only a bounding box
around the collection is needed, consider using Collection.bounds
instead.

## Usage

``` r
gee_collection_geometry(collection, max_error = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- collection:

  (`FeatureCollection`) The collection whose geometries will be
  extracted.

- max_error:

  (`ErrorMargin`) An error margin to use when merging geometries.
  Optional. Server default:
  `{"type":"ErrorMargin","unit":"meters","value":0}`.

## Value

A lazy Earth Engine object of type `Geometry`.

## Details

Calls the Earth Engine algorithm `Collection.geometry`.
