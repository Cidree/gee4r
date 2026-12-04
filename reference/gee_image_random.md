# Generates a random number at each pixel location

Generates a random number at each pixel location. When using the
'uniform' distribution, outputs are in the range of \[0, 1). Using the
'normal' distribution, the outputs have mu=0, sigma=1, but no explicit
limits.

## Usage

``` r
gee_image_random(seed = NULL, distribution = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- seed:

  (`Long`) Seed for the random number generator. Optional. Server
  default: `0`.

- distribution:

  (`String`) The distribution type of random numbers to produce. One of
  'uniform' or 'normal'. Optional. Server default: `"uniform"`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.random`.
