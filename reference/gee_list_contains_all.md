# Returns true if list contains all of the elements of other, regardless of order

Returns true if list contains all of the elements of other, regardless
of order.

## Usage

``` r
gee_list_contains_all(list, other)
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

A lazy Earth Engine object of type `Boolean`.

## Details

Calls the Earth Engine algorithm `List.containsAll`.
