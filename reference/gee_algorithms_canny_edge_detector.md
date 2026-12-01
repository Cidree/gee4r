# Applies the Canny edge detection algorithm to an image

Applies the Canny edge detection algorithm to an image. The output is an
image whose bands have the same names as the input bands, and in which
non-zero values indicate edges, and the magnitude of the value is the
gradient magnitude.

## Usage

``` r
gee_algorithms_canny_edge_detector(image, threshold, sigma = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The image on which to apply edge detection.

- threshold:

  (`Float`) Threshold value. The pixel is only considered for edge
  detection if the gradient magnitude is higher than this threshold.

- sigma:

  (`Float`) Sigma value for a gaussian filter applied before edge
  detection. 0 means apply no filtering. Optional. Server default: `1`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `CannyEdgeDetector`.
