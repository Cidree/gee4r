# Returns an inverse-distance weighted estimate of the value at each pixel

Returns an inverse-distance weighted estimate of the value at each
pixel.

## Usage

``` r
gee_feature_collection_inverse_distance(
  collection,
  range,
  property_name,
  mean,
  std_dev,
  gamma = NULL,
  reducer = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- collection:

  (`FeatureCollection`) Feature collection to use as source data for the
  estimation.

- range:

  (`Float`) Size of the interpolation window (in meters).

- property_name:

  (`String`) Name of the numeric property to be estimated.

- mean:

  (`Float`) Global expected mean.

- std_dev:

  (`Float`) Global standard deviation.

- gamma:

  (`Float`) Determines how quickly the estimates tend towards the global
  mean. Optional. Server default: `1`.

- reducer:

  (`Reducer`) Reducer used to collapse the 'propertyName' value of
  overlapping points into a single value. Optional.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `FeatureCollection.inverseDistance`.
