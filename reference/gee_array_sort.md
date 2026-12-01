# Sorts elements of the array along one axis

Sorts elements of the array along one axis.

## Usage

``` r
gee_array_sort(array, keys = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- array:

  (`Array`) Array image to sort.

- keys:

  (`Array`) Optional keys to sort by. If not provided, the values are
  used as the keys. The keys can only have multiple elements along one
  axis, which determines the direction to sort in. Optional.

## Value

A lazy Earth Engine object of type `Array`.

## Details

Calls the Earth Engine algorithm `Array.sort`.
