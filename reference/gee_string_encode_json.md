# Encodes an object to JSON

Encodes an object to JSON. Supports primitives, lists, and dictionaries.

## Usage

``` r
gee_string_encode_json(object)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- object:

  (`Object`) The object to encode.

## Value

A lazy Earth Engine object of type `String`.

## Details

Calls the Earth Engine algorithm `String.encodeJSON`.
