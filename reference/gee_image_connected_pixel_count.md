# Generate an image where each pixel contains the number of 4- or 8-connected neighbors (including ...

Generate an image where each pixel contains the number of 4- or
8-connected neighbors (including itself).

## Usage

``` r
gee_image_connected_pixel_count(input, max_size = NULL, eight_connected = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- input:

  (`Image<unknown bands>`) The input image.

- max_size:

  (`Integer`) The maximum size of the neighborhood in pixels. Optional.
  Server default: `100`.

- eight_connected:

  (`Boolean`) Whether to use 8-connected rather than 4-connected rules.
  Optional. Server default: `true`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.connectedPixelCount`.
