# Combines two dictionaries

Combines two dictionaries. In the case of duplicate names, the output
will contain the value of the second dictionary unless overwrite is
false. Null values in both dictionaries are ignored / removed.

## Usage

``` r
gee_dictionary_combine(first, second, overwrite = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- first:

  (`Dictionary<Object>`)

- second:

  (`Dictionary<Object>`)

- overwrite:

  (`Boolean`) Optional. Server default: `true`.

## Value

A lazy Earth Engine object of type `Dictionary`.

## Details

Calls the Earth Engine algorithm `Dictionary.combine`.
