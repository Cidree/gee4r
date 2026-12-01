# Returns the number of elements in the collection

Returns the number of elements in the collection.

## Usage

``` r
gee_collection_size(collection)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- collection:

  (`FeatureCollection`) The collection to count.

## Value

A lazy Earth Engine object of type `Integer`.

## Details

Calls the Earth Engine algorithm `Collection.size`.
