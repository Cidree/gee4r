# Composites all the images in a collection, using a quality band as a per-pixel ordering function

Composites all the images in a collection, using a quality band as a
per-pixel ordering function.

## Usage

``` r
gee_image_collection_quality_mosaic(collection, quality_band)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- collection:

  (`ImageCollection`) The collection to mosaic.

- quality_band:

  (`String`) The name of the quality band in the collection.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `ImageCollection.qualityMosaic`.
