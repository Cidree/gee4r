# For each band, an output band of the same name is created with the value at the given position ex...

For each band, an output band of the same name is created with the value
at the given position extracted from the input multidimensional pixel in
that band.

## Usage

``` r
gee_image_array_get(image, position)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) Array to get an element from.

- position:

  (`Image<unknown bands>`) The coordinates of the element to get. There
  must be as many scalar bands as there are dimensions in the input
  image.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.arrayGet`.
