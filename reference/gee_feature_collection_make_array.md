# Add a 1-D Array to each feature in a collection by combining a list of properties for each featur...

Add a 1-D Array to each feature in a collection by combining a list of
properties for each feature into a 1-D Array. All of the properties must
be numeric values. If a feature doesn't contain all of the named
properties, or any of them aren't numeric, the feature will be dropped
from the resulting collection.

## Usage

``` r
gee_feature_collection_make_array(collection, properties, name = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- collection:

  (`FeatureCollection`) The input collection from which properties will
  be selected.

- properties:

  (`List<String>`) The properties to select.

- name:

  (`String`) The name of the new array property. Optional. Server
  default: `"array"`.

## Value

A lazy Earth Engine object of type `FeatureCollection`.

## Details

Calls the Earth Engine algorithm `FeatureCollection.makeArray`.
