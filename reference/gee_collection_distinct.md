# Removes duplicates from a collection

Removes duplicates from a collection. Note that duplicates are
determined using a strong hash over the serialized form of the selected
properties.

## Usage

``` r
gee_collection_distinct(collection, properties)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- collection:

  (`FeatureCollection`) The input collection from which objects will be
  selected.

- properties:

  (`Object`) A property name or a list of property names to use for
  comparison. The '.geo' property can be included to compare object
  geometries.

## Value

A lazy Earth Engine object of type `FeatureCollection`.

## Details

Calls the Earth Engine algorithm `Collection.distinct`.
