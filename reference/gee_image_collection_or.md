# Reduces an image collection by setting each pixel to 1 if and only if any of the non-masked value...

Reduces an image collection by setting each pixel to 1 if and only if
any of the non-masked values at that pixel are non-zero across the stack
of all matching bands. Bands are matched by name.

## Usage

``` r
gee_image_collection_or(collection)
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

Calls the Earth Engine algorithm `reduce.or`.
