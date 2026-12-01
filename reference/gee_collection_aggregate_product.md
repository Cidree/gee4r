# Aggregates over a given property of the objects in a collection, calculating the product of the v...

Aggregates over a given property of the objects in a collection,
calculating the product of the values of the selected property.

## Usage

``` r
gee_collection_aggregate_product(collection, property)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- collection:

  (`FeatureCollection`) The collection to aggregate over.

- property:

  (`String`) The property to use from each element of the collection.

## Value

A lazy Earth Engine object of type `Number`.

## Details

Calls the Earth Engine algorithm `AggregateFeatureCollection.product`.
