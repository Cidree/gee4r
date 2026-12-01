# Returns a join that pairs each element from the first collection with a matching element from the...

Returns a join that pairs each element from the first collection with a
matching element from the second collection. The first match is added to
the result as an additional property.

## Usage

``` r
gee_join_save_first(
  match_key,
  ordering = NULL,
  ascending = NULL,
  measure_key = NULL,
  outer = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- match_key:

  (`String`) The property name used to save the match.

- ordering:

  (`String`) The property on which to sort the matches before selecting
  the first. Optional.

- ascending:

  (`Boolean`) Whether the ordering is ascending. Optional. Server
  default: `true`.

- measure_key:

  (`String`) An optional property name used to save the measure of the
  join condition on the match. Optional.

- outer:

  (`Boolean`) If true, primary rows without matches will be included in
  the result. Optional. Server default: `false`.

## Value

A lazy Earth Engine object of type `Join`.

## Details

Calls the Earth Engine algorithm `Join.saveFirst`.
