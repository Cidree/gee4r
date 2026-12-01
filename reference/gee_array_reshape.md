# Reshapes an array to a new list of dimension lengths

Reshapes an array to a new list of dimension lengths.

## Usage

``` r
gee_array_reshape(array, shape)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- array:

  (`Array`) Array to reshape.

- shape:

  (`Array`) New shape to which arrays are converted. If one component of
  the shape is the special value -1, the size of that dimension is
  computed so that the total size remains constant. In particular, a
  shape of \[-1\] flattens into 1-D. At most one component of shape can
  be -1.

## Value

A lazy Earth Engine object of type `Array`.

## Details

Calls the Earth Engine algorithm `Array.reshape`.
