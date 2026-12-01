# For each zero-valued pixel in the source, get the distance to the nearest non-zero pixels in the ...

For each zero-valued pixel in the source, get the distance to the
nearest non-zero pixels in the given direction. \<p\>Returns a band of
floating point distances called distance.

## Usage

``` r
gee_image_directional_distance_transform(
  source,
  angle,
  max_distance,
  label_band = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- source:

  (`Image<unknown bands>`) The source image.

- angle:

  (`Float`) The angle, in degrees, at which to search for non-zero
  pixels.

- max_distance:

  (`Integer`) The maximum distance, in pixels, over which to search.

- label_band:

  (`String`) If provided, multi-band inputs are permitted and only this
  band is used for searching. All other bands are returned and populated
  with the per-band values found at the searched non-zero pixels in the
  label band. Optional.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.directionalDistanceTransform`.
