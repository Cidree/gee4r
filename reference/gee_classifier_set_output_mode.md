# Sets a classifier's output format.\<p\>Refer to https://developers.google.com/earth-engine/guides/c...

Sets a classifier's output format.\<p\>Refer to
https://developers.google.com/earth-engine/guides/classification for a
list of supported modes for each classifier.

## Usage

``` r
gee_classifier_set_output_mode(classifier, mode)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- classifier:

  (`Classifier`) An input classifier.

- mode:

  (`String`) The output mode. One of:\<br\>\<ul\> \<li\>CLASSIFICATION
  (default): The output is the class number.\</li\> \<li\>REGRESSION:
  The output is the result of standard regression.\</li\>
  \<li\>PROBABILITY: The output is the probability that the
  classification is correct.\</li\> \<li\>MULTIPROBABILITY: The output
  is an array of probabilities that each class is correct ordered by
  classes seen.\</li\> \<li\>RAW: The output is an array of the internal
  representation of the classification process. For example, the raw
  votes in multi-decision tree models.\</li\> \<li\>RAW_REGRESSION: The
  output is an array of the internal representation of the regression
  process. For example, the raw predictions of multiple regression
  trees.\</li\>\</ul\>

## Value

A lazy Earth Engine object of type `Classifier`.

## Details

Calls the Earth Engine algorithm `Classifier.setOutputMode`.
