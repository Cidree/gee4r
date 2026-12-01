# Returns a dictionary with only the specified keys

Returns a dictionary with only the specified keys.

## Usage

``` r
gee_dictionary_select(dictionary, selectors, ignore_missing = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- dictionary:

  (`Dictionary<Object>`)

- selectors:

  (`List<String>`) A list of keys or regular expressions to select.

- ignore_missing:

  (`Boolean`) Ignore selectors that don't match at least 1 key.
  Optional. Server default: `false`.

## Value

A lazy Earth Engine object of type `Dictionary`.

## Details

Calls the Earth Engine algorithm `Dictionary.select`.
