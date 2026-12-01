# Construct a dictionary from two parallel lists of keys and values

Construct a dictionary from two parallel lists of keys and values.

## Usage

``` r
gee_dictionary_from_lists(keys, values)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- keys:

  (`List<String>`) A list of keys.

- values:

  (`List<Object>`) A list of values.

## Value

A lazy Earth Engine object of type `Dictionary`.

## Details

Calls the Earth Engine algorithm `Dictionary.fromLists`.
