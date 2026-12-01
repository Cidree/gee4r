# Merges two image collections into one

Merges two image collections into one. The result has all the images
that were in either collection.

## Usage

``` r
gee_image_collection_merge(collection1, collection2)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- collection1:

  (`ImageCollection`) The first collection to merge.

- collection2:

  (`ImageCollection`) The second collection to merge.

## Value

A lazy Earth Engine object of type `ImageCollection`.

## Details

Calls the Earth Engine algorithm `ImageCollection.merge`.
