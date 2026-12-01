# Creates an image of constants from values in a dictionary

Creates an image of constants from values in a dictionary. The bands of
the image are ordered and named according to the names argument. If no
names are specified, the bands are sorted alpha-numerically.

## Usage

``` r
gee_dictionary_to_image(dictionary, names = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- dictionary:

  (`Dictionary<Object>`) The dictionary to convert.

- names:

  (`List<String>`) The order of the output bands. Optional.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Dictionary.toImage`.
