# Groups reducer records by the value of a given input and reduces each group with the given reducer

Groups reducer records by the value of a given input and reduces each
group with the given reducer.

## Usage

``` r
gee_reducer_group(reducer, group_field = NULL, group_name = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- reducer:

  (`Reducer`) The reducer to apply to each group, without the group
  field.

- group_field:

  (`Integer`) The field that contains record groups. Optional. Server
  default: `0`.

- group_name:

  (`String`) The dictionary key that contains the group. Defaults to
  'group'. Optional. Server default: `"group"`.

## Value

A lazy Earth Engine object of type `Reducer`.

## Details

Calls the Earth Engine algorithm `Reducer.group`.
