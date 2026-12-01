# Iterate an algorithm over a list

Iterate an algorithm over a list. The algorithm is expected to take two
objects, the current list item, and the result from the previous
iteration or the value of first for the first iteration.

## Usage

``` r
gee_list_iterate(list, function_, first)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- list:

  (`List<Object>`)

- function\_:

  (`Algorithm`)

- first:

  (`Object`)

## Value

A lazy Earth Engine object of type `Object`.

## Details

Calls the Earth Engine algorithm `List.iterate`.
