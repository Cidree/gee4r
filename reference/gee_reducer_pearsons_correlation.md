# Creates a two-input reducer that computes Pearson's product-moment correlation coefficient and th...

Creates a two-input reducer that computes Pearson's product-moment
correlation coefficient and the 2-sided p-value test for correlation =
0.

## Usage

``` r
gee_reducer_pearsons_correlation()
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Value

A lazy Earth Engine object of type `Reducer`.

## Details

Calls the Earth Engine algorithm `Reducer.pearsonsCorrelation`.
