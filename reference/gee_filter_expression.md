# Constructs a filter tree from a string

Constructs a filter tree from a string.

## Usage

``` r
gee_filter_expression(expression)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- expression:

  (`String`) A string to be parsed into a Filter object (e.g., "property
  \> value"). Supported operators include: \>, \>=, \<, \<=, ==, !=, (),
  !, &&, and \|\|.

## Value

A lazy Earth Engine object of type `Filter`.

## Details

Calls the Earth Engine algorithm `Filter.expression`.
