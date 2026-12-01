# Computes the per-pixel spectral distance between two images

Computes the per-pixel spectral distance between two images. If the
images are array based then only the first band of each image is used;
otherwise all bands are involved in the distance computation. The two
images are therefore expected to contain the same number of bands or
have the same 1-dimensional array length.

## Usage

``` r
gee_image_spectral_distance(image1, image2, metric = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image1:

  (`Image<unknown bands>`) The first image.

- image2:

  (`Image<unknown bands>`) The second image.

- metric:

  (`String`) The spectral distance metric to use. One of 'sam' (spectral
  angle mapper), 'sid' (spectral information divergence), 'sed' (squared
  Euclidean distance), or 'emd' (earth mover's distance). Optional.
  Server default: `"sam"`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.spectralDistance`.
