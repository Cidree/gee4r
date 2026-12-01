# Cut an array along one or more axes

Cut an array along one or more axes.

## Usage

``` r
gee_array_cut(array, position)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- array:

  (`Array`) The array to cut.

- position:

  (`List<Integer>`) Cut an array along one or more axes. The positions
  args specifies either a single value for each axis of the array, or
  -1, indicating the whole axis. The output will be an array that has
  the same dimensions as the input, with a length of 1 on each axis that
  was not -1 in the positions array.

## Value

A lazy Earth Engine object of type `Array`.

## Details

Calls the Earth Engine algorithm `Array.cut`.
