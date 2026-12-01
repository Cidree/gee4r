# Produces an RGB or grayscale visualization of an image

Produces an RGB or grayscale visualization of an image. Each of the
gain, bias, min, max and gamma arguments can take either a single value,
which will be applied to all bands, or a list of values the same length
as bands.

## Usage

``` r
gee_image_visualize(
  image,
  bands = NULL,
  gain = NULL,
  bias = NULL,
  min = NULL,
  max = NULL,
  gamma = NULL,
  opacity = NULL,
  palette = NULL,
  force_rgb_output = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The image to visualize.

- bands:

  (`Object`) A list of the bands to visualize. If empty, the first 3 are
  used. Optional.

- gain:

  (`Object`) The visualization gain(s) to use. Optional.

- bias:

  (`Object`) The visualization bias(es) to use. Optional.

- min:

  (`Object`) The value(s) to map to RGB8 value 0. Optional.

- max:

  (`Object`) The value(s) to map to RGB8 value 255. Optional.

- gamma:

  (`Object`) The gamma correction factor(s) to use. Optional.

- opacity:

  (`Number`) The opacity scaling factor to use. Optional.

- palette:

  (`Object`) The color palette to use. List of CSS color identifiers or
  hexadecimal color strings (e.g., \['red', '00FF00', 'blueviolet'\]).
  Optional.

- force_rgb_output:

  (`Boolean`) Whether to produce RGB output even for single-band inputs.
  Optional. Server default: `false`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.visualize`.
