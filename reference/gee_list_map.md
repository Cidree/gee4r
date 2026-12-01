# Map an algorithm over a list

Map an algorithm over a list. The algorithm is expected to take an
Object and return an Object.

## Usage

``` r
gee_list_map(list, base_algorithm, drop_nulls = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- list:

  (`List<Object>`)

- base_algorithm:

  (`Algorithm`)

- drop_nulls:

  (`Boolean`) If true, the mapped algorithm is allowed to return nulls,
  and the elements for which it returns nulls will be dropped. Optional.
  Server default: `false`.

## Value

A lazy Earth Engine object of type `List`.

## Details

Calls the Earth Engine algorithm `List.map`.
