# Fills local minima

Fills local minima. Only works on INT types.

## Usage

``` r
gee_terrain_fill_minima(image, border_value = NULL, neighborhood = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The image to fill.

- border_value:

  (`Long`) The border value. Optional.

- neighborhood:

  (`Integer`) The size of the neighborhood to compute over. Optional.
  Server default: `50`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Terrain.fillMinima`.
