# Checks for string equality with a given object

Checks for string equality with a given object. Returns true if the
target is a string and is lexicographically equal to the reference, or
false otherwise.

## Usage

``` r
gee_string_equals(reference, target)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- reference:

  (`String`) The string to compare for equality.

- target:

  (`Object`) The second object to check for equality.

## Value

A lazy Earth Engine object of type `Boolean`.

## Details

Calls the Earth Engine algorithm `String.equals`.
