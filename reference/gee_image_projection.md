# Returns the default projection of an Image

Returns the default projection of an Image. Throws an error if the bands
of the image don't all have the same projection.

## Usage

``` r
gee_image_projection(image)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The image from which to get the projection.

## Value

A lazy Earth Engine object of type `Projection`.

## Details

Calls the Earth Engine algorithm `Image.projection`.
