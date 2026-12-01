# Returns a join that pairs elements from the primary collection with matching elements from the se...

Returns a join that pairs elements from the primary collection with
matching elements from the secondary collection. Each result has a
'primary' property that contains the element from the primary
collection, and a 'secondary' property containing the matching element
from the secondary collection. If measureKey is specified, the join
measure is also attached to the object as a property.

## Usage

``` r
gee_join_inner(primary_key = NULL, secondary_key = NULL, measure_key = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- primary_key:

  (`String`) The property name used to save the primary match. Optional.
  Server default: `"primary"`.

- secondary_key:

  (`String`) The property name used to save the secondary match.
  Optional. Server default: `"secondary"`.

- measure_key:

  (`String`) An optional property name used to save the measure of the
  join condition. Optional.

## Value

A lazy Earth Engine object of type `Join`.

## Details

Calls the Earth Engine algorithm `Join.inner`.
