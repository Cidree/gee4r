# Creates an image with two bands named 'longitude' and 'latitude', containing the longitude and la...

Creates an image with two bands named 'longitude' and 'latitude',
containing the longitude and latitude at each pixel, in degrees.

## Usage

``` r
gee_image_pixel_lon_lat()
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.pixelLonLat`.
