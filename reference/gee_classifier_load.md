# Creates a Classifier

Creates a Classifier.

## Usage

``` r
gee_classifier_load(id, version = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- id:

  (`String`) The Classifier's Asset ID.

- version:

  (`Long`) The version of the asset. -1 signifies the latest version.
  Optional. Server default: `-1`.

## Value

A lazy Earth Engine object of type `Classifier`.

## Details

Calls the Earth Engine algorithm `Classifier.load`.
