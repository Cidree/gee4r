# Implementation of the Cobweb clustering algorithm

Implementation of the Cobweb clustering algorithm. For more information
see: D. Fisher (1987). Knowledge acquisition via incremental conceptual
clustering. Machine Learning. 2(2):139-172. and J. H. Gennari, P.
Langley, D. Fisher (1990). Models of incremental concept formation.
Artificial Intelligence. 40:11-61.

## Usage

``` r
gee_clusterer_weka_cobweb(acuity = NULL, cutoff = NULL, seed = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- acuity:

  (`Float`) Acuity (minimum standard deviation). Optional. Server
  default: `1`.

- cutoff:

  (`Float`) Cutoff (minimum category utility). Optional. Server default:
  `0.002`.

- seed:

  (`Integer`) Random number seed. Optional. Server default: `42`.

## Value

A lazy Earth Engine object of type `Clusterer`.

## Details

Calls the Earth Engine algorithm `Clusterer.wekaCobweb`.
