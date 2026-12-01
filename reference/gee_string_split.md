# Splits a string on a regular expression, returning a list of strings

Splits a string on a regular expression, returning a list of strings.

## Usage

``` r
gee_string_split(string, regex, flags = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- string:

  (`String`) The string to split.

- regex:

  (`String`) A regular expression to split on. If regex is the empty
  string, then the input string is split into individual characters.

- flags:

  (`String`) A string specifying the regular expression flag: 'i'
  (ignore case). Optional. Server default: `""`.

## Value

A lazy Earth Engine object of type `List`.

## Details

Calls the Earth Engine algorithm `String.split`.
