# Creates an array from the given properties of an object, which must all be numbers

Creates an array from the given properties of an object, which must all
be numbers.

## Usage

``` r
gee_feature_to_array(feature, properties)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- feature:

  (`Feature`) The object from which to select array properties.

- properties:

  (`List<String>`) The property selectors for each array element.

## Value

A lazy Earth Engine object of type `Array`.

## Details

Calls the Earth Engine algorithm `Feature.toArray`.
