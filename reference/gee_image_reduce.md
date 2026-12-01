# Applies a reducer to all of the bands of an image

Applies a reducer to all of the bands of an image. \<p\>The reducer must
have a single input and will be called at each pixel to reduce the stack
of band values. \<p\>The output image will have one band for each
reducer output.

## Usage

``` r
gee_image_reduce(image, reducer)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The image to reduce.

- reducer:

  (`Reducer`) The reducer to apply to the given image.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.reduce`.
