# Calculates slope in degrees from a terrain DEM

Calculates slope in degrees from a terrain DEM. \<p\>The local gradient
is computed using the 4-connected neighbors of each pixel, so missing
values will occur around the edges of an image.

## Usage

``` r
gee_terrain_slope(input)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- input:

  (`Image<unknown bands>`) An elevation image, in meters.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Terrain.slope`.
