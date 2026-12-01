# Computes the discrete medial axis of the zero valued pixels of the first band of the input

Computes the discrete medial axis of the zero valued pixels of the first
band of the input. Outputs 4 bands: \<p\>\<ol\> \<li\>medial - the
medial axis points, scaled by the distance. \<li\>coverage - the number
of points supporting each medial axis point. \<li\>xlabel - the
horizontal distance to the power point for each pixel. \<li\>ylabel -
the vertical distance to the power point for each pixel. \</ol\>

## Usage

``` r
gee_image_medial_axis(image, neighborhood = NULL, units = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The input image.

- neighborhood:

  (`Integer`) Neighborhood size in pixels. Optional. Server default:
  `256`.

- units:

  (`String`) The units of the neighborhood, currently only 'pixels' are
  supported. Optional. Server default: `"pixels"`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.medialAxis`.
