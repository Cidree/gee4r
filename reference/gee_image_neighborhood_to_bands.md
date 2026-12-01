# Turns the neighborhood of a pixel into a set of bands

Turns the neighborhood of a pixel into a set of bands. The neighborhood
is specified using a Kernel and only non-zero-weight kernel values are
used. The weights of the kernel are otherwise ignored. \<p\>Each input
band produces x \* y output bands. Each output band is named 'input_x_y'
where x and y indicate the pixel's location in the kernel. For example,
a 3x3 kernel operating on a 2-band image produces 18 output bands.

## Usage

``` r
gee_image_neighborhood_to_bands(image, kernel)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The image to get pixels from.

- kernel:

  (`Kernel`) The kernel specifying the neighborhood. Zero-weight values
  are ignored.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.neighborhoodToBands`.
