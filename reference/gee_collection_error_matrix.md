# Computes a 2D error matrix for a collection by comparing two columns of a collection: one contain...

Computes a 2D error matrix for a collection by comparing two columns of
a collection: one containing the actual values, and one containing
predicted values. The values are expected to be small contiguous
integers, starting from 0. Axis 0 (the rows) of the matrix correspond to
the actual values, and Axis 1 (the columns) to the predicted values.

## Usage

``` r
gee_collection_error_matrix(collection, actual, predicted, order = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- collection:

  (`FeatureCollection`) The input collection.

- actual:

  (`String`) The name of the property containing the actual value.

- predicted:

  (`String`) The name of the property containing the predicted value.

- order:

  (`List<Integer>`) A list of the expected values. If this argument is
  not specified, the values are assumed to be contiguous and span the
  range 0 to maxValue. If specified, only values matching this list are
  used, and the matrix will have dimensions and order matching this
  list. Optional.

## Value

A lazy Earth Engine object of type `ConfusionMatrix`.

## Details

Calls the Earth Engine algorithm `Collection.errorMatrix`.
