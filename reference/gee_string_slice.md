# Returns a substring of the given string

Returns a substring of the given string. If the specified range exceeds
the length of the string, returns a shorter substring.

## Usage

``` r
gee_string_slice(string, start, end = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- string:

  (`String`) The string to subset.

- start:

  (`Integer`) The beginning index, inclusive. Negative numbers count
  backwards from the end of the string.

- end:

  (`Integer`) The ending index, exclusive. Defaults to the length of the
  string. Negative numbers count backwards from the end of the string.
  Optional.

## Value

A lazy Earth Engine object of type `String`.

## Details

Calls the Earth Engine algorithm `String.slice`.
