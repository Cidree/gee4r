# Unmix each pixel with the given endmembers, by computing the pseudo-inverse and multiplying it th...

Unmix each pixel with the given endmembers, by computing the
pseudo-inverse and multiplying it through each pixel. Returns an image
of doubles with the same number of bands as endmembers.

## Usage

``` r
gee_image_unmix(image, endmembers, sum_to_one = NULL, non_negative = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The input image.

- endmembers:

  (`List<List<Float>>`) The endmembers to unmix with.

- sum_to_one:

  (`Boolean`) Constrain the outputs to sum to one. Optional. Server
  default: `false`.

- non_negative:

  (`Boolean`) Constrain the outputs to be non-negative. Optional. Server
  default: `false`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.unmix`.
