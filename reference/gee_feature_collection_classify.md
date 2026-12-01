# Classifies each feature in a collection

Classifies each feature in a collection.

## Usage

``` r
gee_feature_collection_classify(features, classifier, output_name = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- features:

  (`FeatureCollection`) The collection of features to classify. Each
  feature must contain all the properties in the classifier's schema.

- classifier:

  (`Classifier`) The classifier to use.

- output_name:

  (`String`) The name of the output property to be added. This argument
  is ignored if the classifier has more than one output. Optional.
  Server default: `"classification"`.

## Value

A lazy Earth Engine object of type `FeatureCollection`.

## Details

Calls the Earth Engine algorithm `FeatureCollection.classify`.
