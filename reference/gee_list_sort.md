# Sorts the list into ascending order

Sorts the list into ascending order. If the 'keys' argument is provided,
then it is sorted first, and the elements of 'list' are placed in the
same order.

## Usage

``` r
gee_list_sort(list, keys = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- list:

  (`List<Object>`) The list to sort.

- keys:

  (`List<Object>`) Optional keys to sort by. If 'keys' is provided, it
  must have the same length as 'list'. Optional.

## Value

A lazy Earth Engine object of type `List`.

## Details

Calls the Earth Engine algorithm `List.sort`.
