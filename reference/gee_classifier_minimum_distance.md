# Creates a minimum distance classifier for the given distance metric

Creates a minimum distance classifier for the given distance metric. In
CLASSIFICATION mode, the nearest class is returned. In REGRESSION mode,
the distance to the nearest class center is returned. In RAW mode, the
distance to every class center is returned.

## Usage

``` r
gee_classifier_minimum_distance(metric = NULL, k_nearest = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- metric:

  (`String`) The distance metric to use. Options are:\<br\>\<ul\>
  \<li\>'euclidean' - Euclidean distance from the unnormalized class
  mean.\</li\> \<li\>'cosine' - spectral angle from the unnormalized
  class mean.\</li\> \<li\>'mahalanobis' - Mahalanobis distance from the
  class mean.\</li\> \<li\>'manhattan' - Manhattan distance from the
  unnormalized class mean.\</li\>\</ul\> Optional. Server default:
  `"euclidean"`.

- k_nearest:

  (`Integer`) If greater than 1, the result will contain an array of the
  k nearest neighbors or distances, based on the output mode setting. If
  kNearest is greater than the total number of classes, it will be set
  equal to the number of classes. Optional. Server default: `1`.

## Value

A lazy Earth Engine object of type `Classifier`.

## Details

Calls the Earth Engine algorithm `Classifier.minimumDistance`.
