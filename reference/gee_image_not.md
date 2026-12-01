# Returns 0 if the input is non-zero, and 1 otherwise

Returns 0 if the input is non-zero, and 1 otherwise.

## Usage

``` r
gee_image_not(value)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- value:

  (`Image<unknown bands>`) The image to which the operation is applied.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.not`.
