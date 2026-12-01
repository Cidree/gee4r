# Computes a simple cloud-likelihood score in the range \[0,100\] using a combination of brightness, ...

Computes a simple cloud-likelihood score in the range \[0,100\] using a
combination of brightness, temperature, and NDSI. This is not a robust
cloud detector, and is intended mainly to compare multiple looks at the
same point for \*relative\* cloud likelihood.

## Usage

``` r
gee_landsat_simple_cloud_score(image)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The Landsat TOA image to process.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Landsat.simpleCloudScore`.
