# Returns a new string with some or all matches of a pattern replaced

Returns a new string with some or all matches of a pattern replaced.

## Usage

``` r
gee_string_replace(input, regex, replacement, flags = NULL)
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

- replacement:

  (`String`) The string that replaces the matched substring.

- flags:

  (`String`) A string specifying a combination of regular expression
  flags, specifically one or more of: 'g' (global match) or 'i' (ignore
  case) Optional. Server default: `""`.

## Value

A lazy Earth Engine object of type `String`.

## Details

Calls the Earth Engine algorithm `String.replace`.
