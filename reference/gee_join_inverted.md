# Returns a join that produces the elements of the primary collection that match no elements of the...

Returns a join that produces the elements of the primary collection that
match no elements of the secondary collection. No properties are added
to the results.

## Usage

``` r
gee_join_inverted()
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Value

A lazy Earth Engine object of type `Join`.

## Details

Calls the Earth Engine algorithm `Join.inverted`.
