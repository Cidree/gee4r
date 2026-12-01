# Creates a shadow band, with output 1 where pixels are illuminated and 0 where they are shadowed

Creates a shadow band, with output 1 where pixels are illuminated and 0
where they are shadowed. \<p\>Takes as input an elevation band, azimuth
and zenith of the light source in degrees, a neighborhood size, and
whether or not to apply hysteresis when a shadow appears. Currently,
this algorithm only works for Mercator projections, in which light rays
are parallel.

## Usage

``` r
gee_terrain_hill_shadow(
  image,
  azimuth,
  zenith,
  neighborhood_size = NULL,
  hysteresis = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The image to which to apply the shadow
  algorithm, in which each pixel should represent an elevation in
  meters.

- azimuth:

  (`Float`) Azimuth in degrees.

- zenith:

  (`Float`) Zenith in degrees.

- neighborhood_size:

  (`Integer`) Neighborhood size. Optional. Server default: `0`.

- hysteresis:

  (`Boolean`) Use hysteresis. Less physically accurate, but may generate
  better images. Optional. Server default: `false`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Terrain.hillShadow`.
