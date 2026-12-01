# Converts an image collection into an image of 2D arrays

Converts an image collection into an image of 2D arrays. At each pixel,
the images that have valid (unmasked) values in all bands are laid out
along the first axis of the array in the order they appear in the image
collection. The bands of each image are laid out along the second axis
of the array, in the order the bands appear in that image. The array
element type will be the union of the types of each band.

## Usage

``` r
gee_image_collection_to_array(collection)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- collection:

  (`ImageCollection`) Image collection to convert to an array image.
  Bands must have scalar values, not array values.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `ImageCollection.toArray`.
