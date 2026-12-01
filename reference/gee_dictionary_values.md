# Returns the values of a dictionary as a list

Returns the values of a dictionary as a list. If no keys are specified,
all values are returned in the natural ordering of the dictionary's
keys.

## Usage

``` r
gee_dictionary_values(dictionary, keys = NULL)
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

## Value

A lazy Earth Engine object of type `List`.

## Details

Calls the Earth Engine algorithm `Dictionary.values`.
