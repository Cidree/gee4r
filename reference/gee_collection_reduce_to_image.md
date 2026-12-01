# Creates an image from a feature collection by applying a reducer over the selected properties of ...

Creates an image from a feature collection by applying a reducer over
the selected properties of all the features that intersect each pixel.

## Usage

``` r
gee_collection_reduce_to_image(collection, properties, reducer)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- collection:

  (`FeatureCollection`) Feature collection to intersect with each output
  pixel.

- properties:

  (`List<String>`) Properties to select from each feature and pass into
  the reducer.

- reducer:

  (`Reducer`) A Reducer to combine the properties of each intersecting
  feature into a final result to store in the pixel.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Collection.reduceToImage`.
