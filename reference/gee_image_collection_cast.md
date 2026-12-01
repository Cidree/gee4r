# Casts some or all bands of each image in an ImageCollection to the specified types

Casts some or all bands of each image in an ImageCollection to the
specified types.

## Usage

``` r
gee_image_collection_cast(collection, band_types, band_order)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- collection:

  (`ImageCollection`) The image collection to cast.

- band_types:

  (`Dictionary<Object>`) A dictionary from band name to band types.
  Types can be PixelTypes or strings. The valid strings are: 'int8',
  'int16', 'int32', 'int64', 'uint8', 'uint16', 'uint32', 'byte',
  'short', 'int', 'long', 'float', and 'double'. Must include all bands
  already in any image in the collection. If this includes bands that
  are not already in an input image, they will be added to the image as
  transparent bands.

- band_order:

  (`List<String>`) A list specifying the order of the bands in the
  result. Must match the keys of bandTypes.

## Value

A lazy Earth Engine object of type `ImageCollection`.

## Details

Calls the Earth Engine algorithm `ImageCollection.cast`.
