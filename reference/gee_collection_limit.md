# Applies an ordering and limit to a given collection

Applies an ordering and limit to a given collection.

## Usage

``` r
gee_collection_limit(collection, limit = NULL, key = NULL, ascending = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- collection:

  (`FeatureCollection`) The collection to limit or order.

- limit:

  (`Integer`) The maximum number of items in the output collection. null
  is used to represent no limit. Optional.

- key:

  (`String`) The property on which the collection is sorted. Optional.

- ascending:

  (`Boolean`) Whether the sorting is ascending rather than descending.
  Optional. Server default: `true`.

## Value

A lazy Earth Engine object of type `FeatureCollection`.

## Details

Calls the Earth Engine algorithm `Collection.limit`.
