# Clips an image to the bounds of a Geometry, and scales the clipped image to a particular size or ...

Clips an image to the bounds of a Geometry, and scales the clipped image
to a particular size or scale. Caution: providing a large or complex
collection as the \`geometry\` argument can result in poor performance.
Collating the geometry of collections does not scale well; use the
smallest collection (or geometry) that is required to achieve the
desired outcome.

## Usage

``` r
gee_image_clip_to_bounds_and_scale(
  input,
  geometry = NULL,
  width = NULL,
  height = NULL,
  max_dimension = NULL,
  scale = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- input:

  (`Image<unknown bands>`) The image to clip and scale.

- geometry:

  (`Geometry`) The Geometry to clip the image to. The image will be
  clipped to the bounding box, in the image's projection, of this
  geometry. Optional.

- width:

  (`Integer`) The width to scale the image to, in pixels. Must be
  provided along with "height". Exclusive with "maxDimension" and
  "scale". Optional.

- height:

  (`Integer`) The height to scale the image to, in pixels. Must be
  provided along with "width". Exclusive with "maxDimension" and
  "scale". Optional.

- max_dimension:

  (`Integer`) The maximum dimension to scale the image to, in pixels.
  Exclusive with "width", "height" and "scale". Optional.

- scale:

  (`Float`) If scale is specified, then the projection is scaled by
  dividing the specified scale value by the nominal size of a meter in
  the image's projection. Exclusive with "width", "height", and
  "maxDimension". Optional.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.clipToBoundsAndScale`.
