# Creates a two-band image containing the x and y coordinates of each pixel in the given projection

Creates a two-band image containing the x and y coordinates of each
pixel in the given projection.

## Usage

``` r
gee_image_pixel_coordinates(projection)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- projection:

  (`Projection`) The projection in which to provide pixels.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.pixelCoordinates`.
