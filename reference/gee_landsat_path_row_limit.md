# Limits requests to an ImageCollection of Landsat scenes to return a controllable number of the be...

Limits requests to an ImageCollection of Landsat scenes to return a
controllable number of the best scenes for each request. This is
intended for use with statistical algorithms like median composites that
need a certain amount of good data to perform well, but that do not
benefit substantially from additional data beyond that while becoming
needlessly expensive. The default arguments select approximately one
year's worth of good data. Note that in rare circumstances, when the
tile boundary aligns with a Landsat WRS cell boundary, queries for
adjacent tiles may yield conflicting results. This is why it is
important that this algorithm only be used with statistical methods that
can tolerate these inconsistencies.

## Usage

``` r
gee_landsat_path_row_limit(
  collection,
  max_scenes_per_path_row = NULL,
  max_scenes_total = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- collection:

  (`ImageCollection`) The Landsat ImageCollection to limit.

- max_scenes_per_path_row:

  (`Integer`) The max number of scenes to return per path/row. Optional.
  Server default: `25`.

- max_scenes_total:

  (`Integer`) The max number of scenes to return per request total.
  Optional. Server default: `100`.

## Value

A lazy Earth Engine object of type `ImageCollection`.

## Details

Calls the Earth Engine algorithm `Landsat.pathRowLimit`.
