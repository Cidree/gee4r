# Casts some or all bands of an image to the specified types

Casts some or all bands of an image to the specified types.

## Usage

``` r
gee_image_cast(image, band_types, band_order = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The image to cast.

- band_types:

  (`Dictionary<Object>`) A dictionary from band name to band types.
  Types can be PixelTypes or strings. The valid strings are: 'int8',
  'int16', 'int32', 'int64', 'uint8', 'uint16', 'uint32', 'byte',
  'short', 'int', 'long', 'float', and 'double'. If bandTypes includes
  bands that are not already in the input image, they will be added to
  the image as transparent bands. If bandOrder isn't also specified, new
  bands will be appended in alphabetical order.

- band_order:

  (`List<String>`) A list specifying the order of the bands in the
  result. If specified, must match the full list of bands in the result.
  Optional.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.cast`.
