# Applies a filter to a given collection

Applies a filter to a given collection.

## Usage

``` r
gee_collection_filter(collection, filter)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- collection:

  (`FeatureCollection`) The collection to filter.

- filter:

  (`Object`) The filter to apply to the collection. Either a Filter
  object or a string to be parsed into a Filter object (e.g., "property
  \> value"). Supported operators include: \>, \>=, \<, \<=, ==, !=, (),
  !, &&, \|\|, as well as 'and', 'or', 'not', and 'in' for inList.

## Value

A lazy Earth Engine object of type `FeatureCollection`.

## Details

Calls the Earth Engine algorithm `Collection.filter`.
