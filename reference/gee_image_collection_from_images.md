# Returns the image collection containing the given images

Returns the image collection containing the given images.

## Usage

``` r
gee_image_collection_from_images(images)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- images:

  (`List<Image<unknown bands>>`) The images to include in the
  collection.

## Value

A lazy Earth Engine object of type `ImageCollection`.

## Details

Calls the Earth Engine algorithm `ImageCollection.fromImages`.
