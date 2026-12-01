# Applies a clusterer to an image

Applies a clusterer to an image. Returns a new image with a single band
containing values from 0 to N, indicating the cluster each pixel is
assigned to.

## Usage

``` r
gee_image_cluster(image, clusterer, output_name = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The image to cluster. Must contain all the
  bands in the clusterer's schema.

- clusterer:

  (`Clusterer`) The clusterer to use.

- output_name:

  (`String`) The name of the output band. Optional. Server default:
  `"cluster"`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.cluster`.
