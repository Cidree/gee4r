# Converts a single-band image of equal-shape multidimensional pixels to an image of scalar pixels,...

Converts a single-band image of equal-shape multidimensional pixels to
an image of scalar pixels, with one band for each element of the array.

## Usage

``` r
gee_image_array_flatten(image, coordinate_labels, separator = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) Image of multidimensional pixels to flatten.

- coordinate_labels:

  (`List<List<String>>`) Name of each position along each axis. For
  example, 2x2 arrays with axes meaning 'day' and 'color' could have
  labels like \[\['monday', 'tuesday'\], \['red', 'green'\]\], resulting
  in band names 'monday_red', 'monday_green', 'tuesday_red', and
  'tuesday_green'.

- separator:

  (`String`) Separator between array labels in each band name. Optional.
  Server default: `"_"`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.arrayFlatten`.
