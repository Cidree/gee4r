# Extract a property from a feature

Extract a property from a feature.

## Usage

``` r
gee_element_get_string(object, property)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- object:

  (`Element`) The feature to extract the property from.

- property:

  (`String`) The property to extract.

## Value

A lazy Earth Engine object of type `String`.

## Details

Calls the Earth Engine algorithm `Element.getString`.
