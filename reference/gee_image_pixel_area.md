# Generate an image in which the value of each pixel is the area of that pixel in square meters

Generate an image in which the value of each pixel is the area of that
pixel in square meters. The returned image has a single band called
"area."

## Usage

``` r
gee_image_pixel_area()
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.pixelArea`.
