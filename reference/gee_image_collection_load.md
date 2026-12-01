# Returns the image collection given its ID

Returns the image collection given its ID.

## Usage

``` r
gee_image_collection_load(id, version = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- id:

  (`String`) The asset ID of the image collection.

- version:

  (`Long`) The version of the asset. -1 signifies the latest version.
  Optional.

## Value

A lazy Earth Engine object of type `ImageCollection`.

## Details

Calls the Earth Engine algorithm `ImageCollection.load`.
