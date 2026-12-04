# Adds a column of deterministic pseudorandom numbers to a collection

Adds a column of deterministic pseudorandom numbers to a collection. The
outputs are double-precision floating point numbers. When using the
'uniform' distribution (default), outputs are in the range of \[0, 1).
Using the 'normal' distribution, outputs have mu=0, sigma=1, but have no
explicit limits.

## Usage

``` r
gee_collection_random_column(
  collection,
  column_name = NULL,
  seed = NULL,
  distribution = NULL,
  row_keys = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- collection:

  (`FeatureCollection`) The input collection to which to add a random
  column.

- column_name:

  (`String`) The name of the column to add. Optional. Server default:
  `"random"`.

- seed:

  (`Long`) A seed used when generating the random numbers. Optional.
  Server default: `0`.

- distribution:

  (`String`) The distribution type of random numbers to produce; one of
  'uniform' or 'normal'. Optional. Server default: `"uniform"`.

- row_keys:

  (`List<String>`) A list of properties that should uniquely and
  repeatably identify an element of the collection, used to generate the
  random number. Defaults to \[system:index\]. Optional. Server default:
  `["system:index"]`.

## Value

A lazy Earth Engine object of type `FeatureCollection`.

## Details

Calls the Earth Engine algorithm `Collection.randomColumn`.
