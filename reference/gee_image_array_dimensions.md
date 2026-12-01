# Returns the number of dimensions in each array band, and 0 for scalar image bands

Returns the number of dimensions in each array band, and 0 for scalar
image bands.

## Usage

``` r
gee_image_array_dimensions(input)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- input:

  (`Image<unknown bands>`) Input image.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.arrayDimensions`.
