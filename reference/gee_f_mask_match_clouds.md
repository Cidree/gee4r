# Runs the FMask cloud and shadow matching

Runs the FMask cloud and shadow matching. Outputs a single band ('csm'),
containing the computed cloud and shadow masks.

## Usage

``` r
gee_f_mask_match_clouds(
  input,
  cloud,
  shadow,
  btemp,
  scene_low,
  scene_high,
  neighborhood = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- input:

  (`Image<unknown bands>`) The scene for which to compute cloud and
  shadow masks.

- cloud:

  (`Image<unknown bands>`) Potential cloud mask image. Expected to
  contain 1s for cloudy pixels and masked pixels everywhere else.

- shadow:

  (`Image<unknown bands>`) Potential shadow mask image. Expected to
  contain 1s for shadow pixels and masked pixels everywhere else.

- btemp:

  (`Image<unknown bands>`) Brightness temperature image, in Celsius.

- scene_low:

  (`Float`) The 0.175 percentile brightness temperature of the scene.

- scene_high:

  (`Float`) The 0.825 percentile brightness temperature of the scene.

- neighborhood:

  (`Integer`) The neighborhood to pad around each tile. Optional. Server
  default: `50`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `FMask.matchClouds`.
