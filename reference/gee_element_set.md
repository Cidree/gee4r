# Overrides a metadata property of an object

Overrides a metadata property of an object.

## Usage

``` r
gee_element_set(object, key, value = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- object:

  (`Element`) The object on which to set the property.

- key:

  (`String`) The name of the property to set.

- value:

  (`Object`) The new value of the property. Optional.

## Value

A lazy Earth Engine object of type `Element`.

## Details

Calls the Earth Engine algorithm `Element.set`.
