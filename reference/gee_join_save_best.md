# Returns a join that pairs each element from the first collection with a matching element from the...

Returns a join that pairs each element from the first collection with a
matching element from the second collection. The match with the best
join measure is added to each result as an additional property.
\<p\>Join measures are produced when withinDistance or maxDifference
filters are used as the join condition.

## Usage

``` r
gee_join_save_best(match_key, measure_key, outer = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- match_key:

  (`String`) The key used to save the match.

- measure_key:

  (`String`) The key used to save the measure of the join condition on
  the match.

- outer:

  (`Boolean`) If true, primary rows without matches will be included in
  the result. Optional. Server default: `false`.

## Value

A lazy Earth Engine object of type `Join`.

## Details

Calls the Earth Engine algorithm `Join.saveBest`.
