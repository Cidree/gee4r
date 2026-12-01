# Runs a BigQuery query, fetches the results and presents them as a FeatureCollection

Runs a BigQuery query, fetches the results and presents them as a
FeatureCollection.

## Usage

``` r
gee_feature_collection_run_big_query(
  query,
  geometry_column = NULL,
  max_bytes_billed = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- query:

  (`String`) GoogleSQL query to perform on the BigQuery resources.

- geometry_column:

  (`String`) The name of the column to use as the main feature geometry.
  If not specified, the first geometry column will be used. Optional.

- max_bytes_billed:

  (`Long`) Maximum number of bytes billed while processing the query.
  Any BigQuery job that exceeds this limit will fail and won't be
  billed. Optional. Server default: `100000000000`.

## Value

A lazy Earth Engine object of type `FeatureCollection`.

## Details

Calls the Earth Engine algorithm `FeatureCollection.runBigQuery`.
