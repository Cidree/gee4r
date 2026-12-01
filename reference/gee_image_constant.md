# Generates an image containing a constant value everywhere

Generates an image containing a constant value everywhere.

## Usage

``` r
gee_image_constant(value)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- value:

  (`Object`) The value of the pixels in the constant image. Must be a
  number or an Array or a list of numbers or Arrays.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.constant`.
