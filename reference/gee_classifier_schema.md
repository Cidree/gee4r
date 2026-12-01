# Returns the names of the inputs used by this classifier or null if this classifier has not had an...

Returns the names of the inputs used by this classifier or null if this
classifier has not had any training data added yet.

## Usage

``` r
gee_classifier_schema(classifier)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- classifier:

  (`Classifier`)

## Value

A lazy Earth Engine object of type `List`.

## Details

Calls the Earth Engine algorithm `Classifier.schema`.
