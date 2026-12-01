# Aggregates over a given property of the objects in a collection, calculating the total variance o...

Aggregates over a given property of the objects in a collection,
calculating the total variance of the values of the selected property.

## Usage

``` r
gee_collection_aggregate_total_var(collection, property)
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

Calls the Earth Engine algorithm `AggregateFeatureCollection.total_var`.
