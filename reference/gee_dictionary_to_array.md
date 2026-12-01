# Returns numeric values of a dictionary as an array

Returns numeric values of a dictionary as an array. If no keys are
specified, all values are returned in the natural ordering of the
dictionary's keys. The default 'axis' is 0.

## Usage

``` r
gee_dictionary_to_array(dictionary, keys = NULL, axis = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- dictionary:

  (`Dictionary<Object>`)

- keys:

  (`List<String>`) Optional.

- axis:

  (`Integer`) Optional. Server default: `0`.

## Value

A lazy Earth Engine object of type `Array`.

## Details

Calls the Earth Engine algorithm `Dictionary.toArray`.
