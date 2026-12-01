# Calculates slope, aspect, and a simple hillshade from a terrain DEM

Calculates slope, aspect, and a simple hillshade from a terrain DEM.
\<p\>Expects an image containing either a single band of elevation,
measured in meters, or if there's more than one band, one named
'elevation'. Adds output bands named 'slope' and 'aspect' measured in
degrees plus an unsigned byte output band named 'hillshade' for
visualization. All other bands and metadata are copied from the input
image. The local gradient is computed using the 4-connected neighbors of
each pixel, so missing values will occur around the edges of an image.

## Usage

``` r
gee_terrain_products(input)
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

Calls the Earth Engine algorithm `Terrain.products`.
