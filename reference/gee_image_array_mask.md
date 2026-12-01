# Creates an array image where each array-valued pixel is masked with another array-valued pixel, r...

Creates an array image where each array-valued pixel is masked with
another array-valued pixel, retaining only the elements where the mask
is non-zero. If the mask image has one band it will be applied to all
the bands of 'input', otherwise they must have the same number of bands.

## Usage

``` r
gee_image_array_mask(input, mask)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- input:

  (`Image<unknown bands>`) Array image to mask.

- mask:

  (`Image<unknown bands>`) Array image to mask with.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.arrayMask`.
