# Joins two collections

Joins two collections.

## Usage

``` r
gee_join_apply(join, primary, secondary, condition)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- join:

  (`Join`) The join to apply; determines how the results are
  constructed.

- primary:

  (`FeatureCollection`) The primary collection.

- secondary:

  (`FeatureCollection`) The secondary collection.

- condition:

  (`Filter`) The join condition used to select the matches from the two
  collections.

## Value

A lazy Earth Engine object of type `FeatureCollection`.

## Details

Calls the Earth Engine algorithm `Join.apply`.
