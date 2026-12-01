# Extracts a named value from a dictionary

Extracts a named value from a dictionary. If the dictionary does not
contain the given key, then defaultValue is returned, unless it is null.

## Usage

``` r
gee_dictionary_get(dictionary, key, default_value = NULL)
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

- default_value:

  (`Object`) Optional.

## Value

A lazy Earth Engine object of type `Object`.

## Details

Calls the Earth Engine algorithm `Dictionary.get`.
