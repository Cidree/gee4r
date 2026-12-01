# Extracts the value at the given position from the input array

Extracts the value at the given position from the input array.

## Usage

``` r
gee_array_get(array, position)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- array:

  (`Array`) The array to extract from.

- position:

  (`List<Integer>`) The coordinates of the element to get.

## Value

A lazy Earth Engine object of type `Number`.

## Details

Calls the Earth Engine algorithm `Array.get`.
