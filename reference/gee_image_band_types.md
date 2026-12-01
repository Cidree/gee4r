# Returns a dictionary of the image's band types

Returns a dictionary of the image's band types.

## Usage

``` r
gee_image_band_types(image)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The image from which to get band types.

## Value

A lazy Earth Engine object of type `Dictionary`.

## Details

Calls the Earth Engine algorithm `Image.bandTypes`.
