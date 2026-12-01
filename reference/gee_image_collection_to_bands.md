# Converts a collection to a single multi-band image containing all of the bands of every image in ...

Converts a collection to a single multi-band image containing all of the
bands of every image in the collection. Output bands are named by
prefixing the existing band names with the image id from which it came
(e.g., 'image1_band1'). \<p\>Note: The maximum number of bands is 5000.

## Usage

``` r
gee_image_collection_to_bands(collection)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- collection:

  (`ImageCollection`) The input collection.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `ImageCollection.toBands`.
