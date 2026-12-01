# Computes a numeric expression

Computes a numeric expression.

## Usage

``` r
gee_number_expression(expression, vars = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- expression:

  (`String`) A mathematical expression string to be evaluated. In
  addition to the standard arithmetic, boolean and relational operators,
  expressions also support any function in Number, the '.' operator to
  extract child elements from the 'vars' dictionary, and mathematical
  constants Math.PI and Math.E.

- vars:

  (`Dictionary<Object>`) A dictionary of named values that can be used
  in the expression. Optional.

## Value

A lazy Earth Engine object of type `Number`.

## Details

Calls the Earth Engine algorithm `Number.expression`.
