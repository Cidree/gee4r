# Classifies an image

Classifies an image.

## Usage

``` r
gee_image_classify(image, classifier, output_name = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The image to classify. Bands are extracted
  from this image by name and it must contain all the bands named in the
  classifier's schema.

- classifier:

  (`Classifier`) The classifier to use.

- output_name:

  (`String`) The name of the band to be added. If the classifier
  produces more than 1 output, this name is ignored. Optional. Server
  default: `"classification"`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.classify`.
