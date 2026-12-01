# Make predictions for each feature in a collection

Make predictions for each feature in a collection. Predicted properties
are merged with the properties of the input feature.

## Usage

``` r
gee_model_predict_properties(model, collection)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- model:

  (`Model`)

- collection:

  (`FeatureCollection`) The input collection.

## Value

A lazy Earth Engine object of type `FeatureCollection`.

## Details

Calls the Earth Engine algorithm `Model.predictProperties`.
