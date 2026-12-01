# Selects properties from a feature by name or RE2-compatible regex and optionally renames them

Selects properties from a feature by name or RE2-compatible regex and
optionally renames them.

## Usage

``` r
gee_feature_select(
  input,
  property_selectors,
  new_properties = NULL,
  retain_geometry = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- input:

  (`Element`) The feature to select properties from.

- property_selectors:

  (`List<String>`) A list of names or regexes specifying the properties
  to select.

- new_properties:

  (`List<String>`) Optional new names for the output properties. Must
  match the number of properties selected. Optional.

- retain_geometry:

  (`Boolean`) When false, the result will have a NULL geometry.
  Optional. Server default: `true`.

## Value

A lazy Earth Engine object of type `Element`.

## Details

Calls the Earth Engine algorithm `Feature.select`.
