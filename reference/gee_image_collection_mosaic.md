# Composites all the images in a collection, using the mask

Composites all the images in a collection, using the mask.

## Usage

``` r
gee_image_collection_mosaic(collection)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- collection:

  (`ImageCollection`) The collection to mosaic.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `ImageCollection.mosaic`.
