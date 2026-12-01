# Compares two strings lexicographically

Compares two strings lexicographically. Returns: the value 0 if the two
strings are lexicographically equal; -1 if string1 is less than string2;
and 1 if string1 is lexicographically greater than string2.

## Usage

``` r
gee_string_compare_to(string1, string2)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- string1:

  (`String`) The string to compare.

- string2:

  (`String`) The string to be compared.

## Value

A lazy Earth Engine object of type `Integer`.

## Details

Calls the Earth Engine algorithm `String.compareTo`.
