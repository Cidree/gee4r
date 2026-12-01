# Applies a reducer to all of the pixels inside of each 'object'

Applies a reducer to all of the pixels inside of each 'object'. Pixels
are considered to belong to an object if they are connected (8-way) and
have the same value in the 'label' band. The label band is only used to
identify the connectedness; the rest are provided as inputs to the
reducer.

## Usage

``` r
gee_image_reduce_connected_components(
  image,
  reducer,
  label_band = NULL,
  max_size = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The input image.

- reducer:

  (`Reducer`) The reducer to apply to pixels within the connected
  component.

- label_band:

  (`String`) The name of the band to use to detect connectedness. If
  unspecified, the first band is used. Optional.

- max_size:

  (`Integer`) Size of the neighborhood to consider when aggregating
  values. Any objects larger than maxSize in either the horizontal or
  vertical dimension will be masked, since portions of the object might
  be outside of the neighborhood. Optional. Server default: `256`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.reduceConnectedComponents`.
