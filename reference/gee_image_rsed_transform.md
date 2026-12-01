# Reverse Squared Euclidean Distance (RSED) computes the 2D maximal height surface created by placi...

Reverse Squared Euclidean Distance (RSED) computes the 2D maximal height
surface created by placing an inverted parabola over each non-zero pixel
of the input image, where the pixel's value is the height of the
parabola. Viewed as a binary image (zero/not-zero) this is equivalent to
buffering each non-zero input pixel by the square root of its value, in
pixels.

## Usage

``` r
gee_image_rsed_transform(image, neighborhood = NULL, units = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The input image.

- neighborhood:

  (`Integer`) Neighborhood size in pixels. Optional. Server default:
  `256`.

- units:

  (`String`) The units of the neighborhood, currently only 'pixels' are
  supported. Optional. Server default: `"pixels"`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.rsedTransform`.
