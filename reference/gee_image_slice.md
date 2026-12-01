# Selects a contiguous group of bands from an image by position

Selects a contiguous group of bands from an image by position.

## Usage

``` r
gee_image_slice(image, start, end = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The image from which to select bands.

- start:

  (`Integer`) Where to start the selection. Negative numbers select from
  the end, counting backwards.

- end:

  (`Integer`) Where to end the selection. If omitted, selects all bands
  from the start position to the end. Optional.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.slice`.
