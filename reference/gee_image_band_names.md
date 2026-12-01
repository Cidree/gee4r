# Returns a list containing the names of the bands of an image

Returns a list containing the names of the bands of an image.

## Usage

``` r
gee_image_band_names(image)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The image from which to get band names.

## Value

A lazy Earth Engine object of type `List`.

## Details

Calls the Earth Engine algorithm `Image.bandNames`.
