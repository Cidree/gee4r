# Returns the names of the inputs used by this Clusterer, or null if this Clusterer has not had any...

Returns the names of the inputs used by this Clusterer, or null if this
Clusterer has not had any training data added yet.

## Usage

``` r
gee_clusterer_schema(clusterer)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- clusterer:

  (`Clusterer`)

## Value

A lazy Earth Engine object of type `List`.

## Details

Calls the Earth Engine algorithm `Clusterer.schema`.
