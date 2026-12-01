# Converts array bands of an image with equally-shaped, possibly multidimensional pixels to an imag...

Converts array bands of an image with equally-shaped, possibly
multidimensional pixels to an image of arrays with a new shape.

## Usage

``` r
gee_image_array_reshape(image, lengths, dimensions)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The image of arrays to reshape.

- lengths:

  (`Image<unknown bands>`) A 1-band image specifying the new lengths of
  each axis of the input image specified as a 1-D array per pixel. There
  should be 'dimensions' lengths values in each 'shape' array. If one of
  the lengths is -1, then the corresponding length for that axis will be
  computed such that the total size remains constant. In particular, a
  shape of \[-1\] flattens into 1-D. At most one component of shape can
  be -1.

- dimensions:

  (`Integer`) The number of dimensions shared by all output array
  pixels.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.arrayReshape`.
