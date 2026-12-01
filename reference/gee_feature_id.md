# Returns the ID of a given element within a collection

Returns the ID of a given element within a collection. Objects outside
collections are not guaranteed to have IDs.

## Usage

``` r
gee_feature_id(element)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- element:

  (`Element`) The element from which the ID is taken.

## Value

A lazy Earth Engine object of type `String`.

## Details

Calls the Earth Engine algorithm `Feature.id`.
