# Paints the geometries of a collection onto an image, using the given 'color' value to replace eac...

Paints the geometries of a collection onto an image, using the given
'color' value to replace each band's values where any geometry covers
the image (or, if a line width is specified, where the perimeters do).
\<p\>This algorithm is most suitable for converting categorical data
from feature properties to pixels in an image; if you wish to visualize
a collection, consider using FeatureCollection.style instead, which
supports RGB colors whereas this algorithm is strictly 'monochrome'
(using single numeric values).

## Usage

``` r
gee_image_paint(image, feature_collection, color = NULL, width = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The image on which the collection is painted.

- feature_collection:

  (`FeatureCollection`) The collection painted onto the image.

- color:

  (`Object`) The pixel value to paint into every band of the input
  image, either as a number which will be used for all features, or the
  name of a numeric property to take from each feature in the
  collection. Optional. Server default: `0`.

- width:

  (`Object`) Line width, either as a number which will be the line width
  for all geometries, or the name of a numeric property to take from
  each feature in the collection. If unspecified, the geometries will be
  filled instead of outlined. Optional.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.paint`.
