# Apply a reducer to each element of a collection, using the given selectors to determine the inputs

Apply a reducer to each element of a collection, using the given
selectors to determine the inputs. \<p\>Returns a dictionary of results,
keyed with the output names.

## Usage

``` r
gee_collection_reduce_columns(
  collection,
  reducer,
  selectors,
  weight_selectors = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- collection:

  (`FeatureCollection`) The collection to aggregate over.

- reducer:

  (`Reducer`) The reducer to apply.

- selectors:

  (`List<String>`) A selector for each input of the reducer.

- weight_selectors:

  (`List<String>`) A selector for each weighted input of the reducer.
  Optional.

## Value

A lazy Earth Engine object of type `Dictionary`.

## Details

Calls the Earth Engine algorithm `Collection.reduceColumns`.
