# Remaps the value of a specific property in a collection

Remaps the value of a specific property in a collection. Takes two
parallel lists and maps values found in one to values in the other. Any
element with a value that is not specified in the first list is dropped
from the output collection.

## Usage

``` r
gee_collection_remap(collection, lookup_in, lookup_out, column_name)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- collection:

  (`FeatureCollection`) The collection to be modified.

- lookup_in:

  (`List<Object>`) The input mapping values. Restricted to strings and
  integers.

- lookup_out:

  (`List<Integer>`) The output mapping values. Must be the same size as
  lookupIn.

- column_name:

  (`String`) The name of the property to remap.

## Value

A lazy Earth Engine object of type `FeatureCollection`.

## Details

Calls the Earth Engine algorithm `Collection.remap`.
