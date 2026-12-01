# Creates an array image by concatenating each array pixel along the given axis in each band

Creates an array image by concatenating each array pixel along the given
axis in each band.

## Usage

``` r
gee_image_array_cat(image1, image2, axis)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image1:

  (`Image<unknown bands>`) First array image to concatenate.

- image2:

  (`Image<unknown bands>`) Second array image to concatenate.

- axis:

  (`Integer`) Axis to concatenate along.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.arrayCat`.
