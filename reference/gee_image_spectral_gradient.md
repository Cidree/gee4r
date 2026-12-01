# Computes the spectral gradient over all bands of an image (or the first band if the image is Arra...

Computes the spectral gradient over all bands of an image (or the first
band if the image is Array typed) by computing the per-pixel difference
between the spectral erosion and dilation with a given structuring
kernel and distance metric. \<p\>See: Plaza, Antonio, et al.
'Spatial/spectral endmember extraction by multidimensional morphological
operations.' IEEE transactions on geoscience and remote sensing 40.9
(2002): 2025-2041.

## Usage

``` r
gee_image_spectral_gradient(
  image,
  metric = NULL,
  kernel = NULL,
  use_centroid = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The input image.

- metric:

  (`String`) The spectral distance metric to use. One of 'sam' (spectral
  angle mapper), 'sid' (spectral information divergence), 'sed' (squared
  Euclidean distance), or 'emd' (earth mover's distance). Optional.
  Server default: `"sam"`.

- kernel:

  (`Kernel`) Connectedness kernel. Defaults to a square of radius 1
  (8-way connected). Optional.

- use_centroid:

  (`Boolean`) If true, distances are computed from the mean of all
  pixels under the kernel instead of the kernel's center pixel.
  Optional. Server default: `false`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.spectralGradient`.
