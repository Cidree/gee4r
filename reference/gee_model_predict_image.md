# Make predictions from pixel tiles of an image

Make predictions from pixel tiles of an image. The predictions are
merged as bands with the input image. \<p\>The model will receive 0s in
place of masked pixels. The masks of predicted output bands are the
minimum of the masks of the inputs.

## Usage

``` r
gee_model_predict_image(model, image)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- model:

  (`Model`)

- image:

  (`Image<unknown bands>`) The input image.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Model.predictImage`.
