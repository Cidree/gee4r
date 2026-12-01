# Creates a two-input reducer that computes the Spearman's rank-moment correlation

Creates a two-input reducer that computes the Spearman's rank-moment
correlation. See
https://commons.apache.org/proper/commons-math/javadocs/api-3.6/org/apache/commons/math3/stat/correlation/SpearmansCorrelation.html
for details.

## Usage

``` r
gee_reducer_spearmans_correlation()
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Value

A lazy Earth Engine object of type `Reducer`.

## Details

Calls the Earth Engine algorithm `Reducer.spearmansCorrelation`.
