# Concatenates pixels from each band into a single array per pixel

Concatenates pixels from each band into a single array per pixel. The
result will be masked if any input bands are masked.

## Usage

``` r
gee_image_to_array(image, axis = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) Image of bands to convert to an array per
  pixel. Bands must have scalar pixels, or array pixels with equal
  dimensionality.

- axis:

  (`Integer`) Axis to concatenate along; must be at least 0 and at most
  the dimension of the inputs. If the axis equals the dimension of the
  inputs, the result will have 1 more dimension than the inputs.
  Optional. Server default: `0`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.toArray`.
