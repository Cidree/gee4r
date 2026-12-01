# Pairs the elements of two lists to create a list of two-element lists

Pairs the elements of two lists to create a list of two-element lists.
When the input lists are of different sizes, the final list has the same
size as the shortest one.

## Usage

``` r
gee_list_zip(list, other)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- list:

  (`List<Object>`)

- other:

  (`List<Object>`)

## Value

A lazy Earth Engine object of type `List`.

## Details

Calls the Earth Engine algorithm `List.zip`.
