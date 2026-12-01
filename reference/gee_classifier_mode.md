# Returns the classifier mode: \`CLASSIFICATION\`, \`REGRESSION\`, \`PROBABILITY\`, \`MULTIPROBABILITY\`, \`...

Returns the classifier mode: \`CLASSIFICATION\`, \`REGRESSION\`,
\`PROBABILITY\`, \`MULTIPROBABILITY\`, \`RAW\`, or \`RAW_REGRESSION\`.

## Usage

``` r
gee_classifier_mode(classifier)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- classifier:

  (`Classifier`)

## Value

A lazy Earth Engine object of type `String`.

## Details

Calls the Earth Engine algorithm `Classifier.mode`.
