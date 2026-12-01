# Returns a join that pairs each element from the first collection with a group of matching element...

Returns a join that pairs each element from the first collection with a
group of matching elements from the second collection. The list of
matches is added to each result as an additional property. If measureKey
is specified, each match has the value of its join measure attached.
\<p\>Join measures are produced when withinDistance or maxDifference
filters are used as the join condition.

## Usage

``` r
gee_join_save_all(
  matches_key,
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

- matches_key:

  (`String`) The property name used to save the matches list.

- ordering:

  (`String`) The property on which to sort the matches list. Optional.

- ascending:

  (`Boolean`) Whether the ordering is ascending. Optional. Server
  default: `true`.

- measure_key:

  (`String`) An optional property name used to save the measure of the
  join condition on each match. Optional.

- outer:

  (`Boolean`) If true, primary rows without matches will be included in
  the result. Optional. Server default: `false`.

## Value

A lazy Earth Engine object of type `Join`.

## Details

Calls the Earth Engine algorithm `Join.saveAll`.
