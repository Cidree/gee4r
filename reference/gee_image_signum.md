# Computes the signum function (sign) of the input; 0 if the input is 0, 1 if the input is greater ...

Computes the signum function (sign) of the input; 0 if the input is 0, 1
if the input is greater than 0, -1 if the input is less than 0.

## Usage

``` r
gee_image_signum(value)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- value:

  (`Image<unknown bands>`) The image to which the operation is applied.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.signum`.
