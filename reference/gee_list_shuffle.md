# Randomly permute the specified list

Randomly permute the specified list. Note that the permutation order
will always be the same for any given seed, unless the value for seed is
'false'.

## Usage

``` r
gee_list_shuffle(list, seed = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- list:

  (`List<Object>`)

- seed:

  (`Object`) A long integer to use as a seed for the randomization. If
  the boolean value of 'false' is passed, then a completely random and
  unreproducible order will be generated. Optional.

## Value

A lazy Earth Engine object of type `List`.

## Details

Calls the Earth Engine algorithm `List.shuffle`.
