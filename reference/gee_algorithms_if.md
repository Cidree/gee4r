# Selects one of its inputs based on a condition, similar to an if-then-else construct

Selects one of its inputs based on a condition, similar to an
if-then-else construct.

## Usage

``` r
gee_algorithms_if(condition = NULL, true_case = NULL, false_case = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- condition:

  (`Object`) The condition that determines which result is returned. If
  this is not a boolean, it is interpreted as a boolean by the following
  rules: - Numbers that are equal to 0 or a NaN are false. - Empty
  strings, lists and dictionaries are false. - Null is false. -
  Everything else is true. Optional.

- true_case:

  (`Object`) The result to return if the condition is true. Optional.

- false_case:

  (`Object`) The result to return if the condition is false. Optional.

## Value

A lazy Earth Engine object of type `Object`.

## Details

Calls the Earth Engine algorithm `If`.
