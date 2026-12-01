# Compute a polynomial at each pixel using the given coefficients

Compute a polynomial at each pixel using the given coefficients.

## Usage

``` r
gee_image_polynomial(image, coefficients)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The input image.

- coefficients:

  (`List<Float>`) The polynomial coefficients in increasing order of
  degree starting with the constant term.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.polynomial`.
