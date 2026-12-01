# Searches a string for the first occurrence of a substring

Searches a string for the first occurrence of a substring. Returns the
index of the first match, or -1.

## Usage

``` r
gee_string_index(target, pattern)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- target:

  (`String`) The string to search.

- pattern:

  (`String`) The string to find.

## Value

A lazy Earth Engine object of type `Integer`.

## Details

Calls the Earth Engine algorithm `String.index`.
