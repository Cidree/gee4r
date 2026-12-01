# Copies metadata properties from one element to another

Copies metadata properties from one element to another.

## Usage

``` r
gee_element_copy_properties(
  destination = NULL,
  source = NULL,
  properties = NULL,
  exclude = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- destination:

  (`Element`) The object whose properties to override. Optional.

- source:

  (`Element`) The object from which to copy the properties. Optional.

- properties:

  (`List<String>`) The properties to copy. If omitted, all ordinary
  (i.e. non-system) properties are copied. Optional.

- exclude:

  (`List<String>`) The list of properties to exclude when copying all
  properties. Must not be specified if properties is. Optional.

## Value

A lazy Earth Engine object of type `Element`.

## Details

Calls the Earth Engine algorithm `Element.copyProperties`.
