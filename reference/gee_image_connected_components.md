# Finds connected components with the same value of the first band of the input and labels them wit...

Finds connected components with the same value of the first band of the
input and labels them with a globally unique value. Connectedness is
specified by the given kernel. Objects larger than maxSize are
considered background, and are masked.

## Usage

``` r
gee_image_connected_components(image, connectedness, max_size)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The image to label.

- connectedness:

  (`Kernel`) Connectedness kernel.

- max_size:

  (`Integer`) Maximum size of objects to be labeled.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.connectedComponents`.
