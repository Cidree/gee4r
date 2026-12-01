# Rename elements in a dictionary

Rename elements in a dictionary.

## Usage

``` r
gee_dictionary_rename(dictionary, from, to, overwrite = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- dictionary:

  (`Dictionary<Object>`)

- from:

  (`List<String>`) A list of keys to be renamed.

- to:

  (`List<String>`) A list of the new names for the keys listed in the
  'from' parameter. Must have the same length as the 'from' list.

- overwrite:

  (`Boolean`) Allow overwriting existing properties with the same name.
  Optional. Server default: `false`.

## Value

A lazy Earth Engine object of type `Dictionary`.

## Details

Calls the Earth Engine algorithm `Dictionary.rename`.
