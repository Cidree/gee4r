# Merges all geometries in a given collection into one and returns a collection containing a single...

Merges all geometries in a given collection into one and returns a
collection containing a single feature with only an ID of 'union_result'
and a geometry.

## Usage

``` r
gee_collection_union(collection, max_error = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- collection:

  (`FeatureCollection`) The collection being merged.

- max_error:

  (`ErrorMargin`) The maximum error allowed when performing any
  necessary reprojections. If not specified, defaults to the error
  margin requested from the output. Optional.

## Value

A lazy Earth Engine object of type `FeatureCollection`.

## Details

Calls the Earth Engine algorithm `Collection.union`.
