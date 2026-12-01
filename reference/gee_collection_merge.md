# Merges two collections into one

Merges two collections into one. The result has all the elements that
were in either collection. \<p\>Elements from the first collection will
have IDs prefixed with "1\_" and elements from the second collection
will have IDs prefixed with "2\_". \<p\>Note: If many collections need
to be merged, consider placing them all in a collection and using
FeatureCollection.flatten() instead. Repeated use of
FeatureCollection.merge() will result in increasingly long element IDs
and reduced performance.

## Usage

``` r
gee_collection_merge(collection1, collection2)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- collection1:

  (`FeatureCollection`) The first collection to merge.

- collection2:

  (`FeatureCollection`) The second collection to merge.

## Value

A lazy Earth Engine object of type `FeatureCollection`.

## Details

Calls the Earth Engine algorithm `Collection.merge`.
