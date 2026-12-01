# Matches a string against a regular expression

Matches a string against a regular expression. Returns a list of
matching strings.

## Usage

``` r
gee_string_match(input, regex, flags = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- input:

  (`String`) The string in which to search.

- regex:

  (`String`) The regular expression to match.

- flags:

  (`String`) A string specifying a combination of regular expression
  flags, specifically one or more of: 'g' (global match) or 'i' (ignore
  case). Optional. Server default: `""`.

## Value

A lazy Earth Engine object of type `List`.

## Details

Calls the Earth Engine algorithm `String.match`.
