# Reads data from a BigQuery table and presents the results as a FeatureCollection

Reads data from a BigQuery table and presents the results as a
FeatureCollection.

## Usage

``` r
gee_feature_collection_load_big_query_table(table, geometry_column = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- table:

  (`String`) Path to BigQuery table in a \`project.dataset.table\`
  format.

- geometry_column:

  (`String`) The name of the column to use as the main feature geometry.
  If not specified, the first column with GEOGRAPHY type will be used.
  Optional.

## Value

A lazy Earth Engine object of type `FeatureCollection`.

## Details

Calls the Earth Engine algorithm `FeatureCollection.loadBigQueryTable`.
