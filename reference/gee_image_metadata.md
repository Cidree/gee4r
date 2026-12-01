# Generates a constant image of type double from a metadata property

Generates a constant image of type double from a metadata property.

## Usage

``` r
gee_image_metadata(image, property, name = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The image from which to get the metadata

- property:

  (`String`) The property from which to take the value.

- name:

  (`String`) The name for the output band. If unspecified, it will be
  the same as the property name. Optional.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.metadata`.
