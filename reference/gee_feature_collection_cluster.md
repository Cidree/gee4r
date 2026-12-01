# Clusters each feature in a collection, adding a new column to each feature containing the cluster...

Clusters each feature in a collection, adding a new column to each
feature containing the cluster number to which it has been assigned.

## Usage

``` r
gee_feature_collection_cluster(features, clusterer, output_name = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- features:

  (`FeatureCollection`) The collection of features to cluster. Each
  feature must contain all the properties in the clusterer's schema.

- clusterer:

  (`Clusterer`) The clusterer to use.

- output_name:

  (`String`) The name of the output property to be added. Optional.
  Server default: `"cluster"`.

## Value

A lazy Earth Engine object of type `FeatureCollection`.

## Details

Calls the Earth Engine algorithm `FeatureCollection.cluster`.
