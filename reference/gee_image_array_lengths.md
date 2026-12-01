# Returns a 1D array image with the length of each array axis

Returns a 1D array image with the length of each array axis.

## Usage

``` r
gee_image_array_lengths(input)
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

Calls the Earth Engine algorithm `Image.arrayLengths`.
