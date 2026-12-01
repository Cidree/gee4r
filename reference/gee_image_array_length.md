# Returns the length of each pixel's array along the given axis

Returns the length of each pixel's array along the given axis.

## Usage

``` r
gee_image_array_length(input, axis)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- input:

  (`Image<unknown bands>`) Input image.

- axis:

  (`Integer`) The axis along which to take the length.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.arrayLength`.
