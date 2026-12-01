# Returns the acquisition time of an image as a Date object

Returns the acquisition time of an image as a Date object. This helper
function is equivalent to \`ee.Date(image.get('system:time_start'))\`.

## Usage

``` r
gee_image_date(image)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The image whose acquisition time to return.

## Value

A lazy Earth Engine object of type `Date`.

## Details

Calls the Earth Engine algorithm `Image.date`.
