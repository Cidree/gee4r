# Returns a dictionary with the specified keys removed

Returns a dictionary with the specified keys removed.

## Usage

``` r
gee_dictionary_remove(dictionary, selectors, ignore_missing = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- dictionary:

  (`Dictionary<Object>`)

- selectors:

  (`List<String>`) A list of key names or regular expressions of key
  names to remove.

- ignore_missing:

  (`Boolean`) Ignore selectors that don't match at least 1 key.
  Optional. Server default: `false`.

## Value

A lazy Earth Engine object of type `Dictionary`.

## Details

Calls the Earth Engine algorithm `Dictionary.remove`.
