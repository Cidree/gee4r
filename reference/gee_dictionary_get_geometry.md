# Extracts a named geometry value from a dictionary

Extracts a named geometry value from a dictionary.

## Usage

``` r
gee_dictionary_get_geometry(dictionary, key)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- dictionary:

  (`Dictionary<Object>`)

- key:

  (`String`)

## Value

A lazy Earth Engine object of type `Geometry`.

## Details

Calls the Earth Engine algorithm `Dictionary.getGeometry`.
