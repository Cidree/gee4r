# Scales the input so that the range of input values \[low, high\] becomes \[0, 1\]

Scales the input so that the range of input values \[low, high\] becomes
\[0, 1\]. Values outside the range are NOT clamped. This algorithm
always produces floating point pixels.

## Usage

``` r
gee_image_unit_scale(input, low, high)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- input:

  (`Image<unknown bands>`) The image to scale.

- low:

  (`Float`) The value mapped to 0.

- high:

  (`Float`) The value mapped to 1.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.unitScale`.
