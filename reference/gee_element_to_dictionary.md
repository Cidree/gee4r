# Extract properties from a feature as a dictionary

Extract properties from a feature as a dictionary.

## Usage

``` r
gee_element_to_dictionary(element, properties = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- element:

  (`Element`) The feature to extract the property from.

- properties:

  (`List<String>`) The list of properties to extract. Defaults to all
  non-system properties. Optional.

## Value

A lazy Earth Engine object of type `Dictionary`.

## Details

Calls the Earth Engine algorithm `Element.toDictionary`.
