# Returns the elements of a collection as a list

Returns the elements of a collection as a list.

## Usage

``` r
gee_collection_to_list(collection, count, offset = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- collection:

  (`FeatureCollection`) The input collection to fetch.

- count:

  (`Integer`) The maximum number of elements to fetch.

- offset:

  (`Integer`) The number of elements to discard from the start. If set,
  (offset + count) elements will be fetched and the first offset
  elements will be discarded. Optional. Server default: `0`.

## Value

A lazy Earth Engine object of type `List`.

## Details

Calls the Earth Engine algorithm `Collection.toList`.
