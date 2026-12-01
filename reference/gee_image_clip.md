# Clips an image to a Geometry or Feature (use clipToCollection to clip an image to a FeatureCollec...

Clips an image to a Geometry or Feature (use clipToCollection to clip an
image to a FeatureCollection). The output bands correspond exactly to
the input bands, except data not covered by the geometry is masked. The
output image retains the metadata of the input image.

## Usage

``` r
gee_image_clip(input, geometry)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- input:

  (`Image<unknown bands>`) The image to clip.

- geometry:

  (`Object`) The Geometry or Feature to clip to.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.clip`.
