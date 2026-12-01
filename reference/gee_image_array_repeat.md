# Repeats each array pixel along the given axis

Repeats each array pixel along the given axis. Each output pixel will
have the shape of the input pixel, except length along the repeated
axis, which will be multiplied by the number of copies.

## Usage

``` r
gee_image_array_repeat(input, axis, copies)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- input:

  (`Image<unknown bands>`) Image of array pixels to be repeated.

- axis:

  (`Integer`) Axis along which to repeat each pixel's array.

- copies:

  (`Image<unknown bands>`) Number of copies of each pixel.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.arrayRepeat`.
