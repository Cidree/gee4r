# Returns the image given its ID

Returns the image given its ID.

## Usage

``` r
gee_image_load(id, version = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- id:

  (`String`) The asset ID of the image.

- version:

  (`Long`) The version of the asset. -1 signifies the latest version.
  Optional. Server default: `-1`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.load`.
