# Reduces an image collection by calculating the median of all values at each pixel across the stac...

Reduces an image collection by calculating the median of all values at
each pixel across the stack of all matching bands. Bands are matched by
name.

## Usage

``` r
gee_image_collection_median(collection)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- collection:

  (`ImageCollection`) The image collection to reduce.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `reduce.median`.
