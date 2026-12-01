# Returns a Collection containing the specified features

Returns a Collection containing the specified features.

## Usage

``` r
gee_collection(features)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- features:

  (`List<Element>`) The features comprising the collection.

## Value

A lazy Earth Engine object of type `FeatureCollection`.

## Details

Calls the Earth Engine algorithm `Collection`.
