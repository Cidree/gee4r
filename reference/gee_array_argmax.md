# Returns the position, as a list of indices in each array axis, of the maximum value in an array, ...

Returns the position, as a list of indices in each array axis, of the
maximum value in an array, or null if the array is empty. If there are
multiple occurrences of the maximum, returns the position of the first.

## Usage

``` r
gee_array_argmax(array)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- array:

  (`Array`)

## Value

A lazy Earth Engine object of type `List`.

## Details

Calls the Earth Engine algorithm `Array.argmax`.
