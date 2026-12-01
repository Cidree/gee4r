# Transposes two dimensions of each array pixel

Transposes two dimensions of each array pixel.

## Usage

``` r
gee_image_matrix_transpose(input, axis1 = NULL, axis2 = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- input:

  (`Image<unknown bands>`) Input image.

- axis1:

  (`Integer`) First axis to swap. Optional. Server default: `0`.

- axis2:

  (`Integer`) Second axis to swap. Optional. Server default: `1`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.matrixTranspose`.
