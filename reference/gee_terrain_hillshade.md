# Computes a simple hillshade from a DEM

Computes a simple hillshade from a DEM.

## Usage

``` r
gee_terrain_hillshade(input, azimuth = NULL, elevation = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- input:

  (`Image<unknown bands>`) An elevation image, in meters.

- azimuth:

  (`Float`) The illumination azimuth in degrees from north. Optional.
  Server default: `270`.

- elevation:

  (`Float`) The illumination elevation in degrees. Optional. Server
  default: `45`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Terrain.hillshade`.
