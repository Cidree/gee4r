# Returns the distance, as determined by the specified distance metric, to the nearest non-zero val...

Returns the distance, as determined by the specified distance metric, to
the nearest non-zero valued pixel in the input. The output contains
values for all pixels within the given neighborhood size, regardless of
the input's mask. Note: the default distance metric returns squared
distance.

## Usage

``` r
gee_image_fast_distance_transform(
  image,
  neighborhood = NULL,
  units = NULL,
  metric = NULL
)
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

- metric:

  (`String`) Distance metric to use: options are \`squared_euclidean\`,
  \`manhattan\` or \`chebyshev\`. Optional. Server default:
  `"squared_euclidean"`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.fastDistanceTransform`.
