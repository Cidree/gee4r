# Returns the results of sampling a Kriging estimator at each pixel

Returns the results of sampling a Kriging estimator at each pixel.

## Usage

``` r
gee_feature_collection_kriging(
  collection,
  property_name,
  shape,
  range,
  sill,
  nugget,
  max_distance = NULL,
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

- property_name:

  (`String`) Property to be estimated (must be numeric).

- shape:

  (`String`) Semivariogram shape (one of {exponential, gaussian,
  spherical}).

- range:

  (`Float`) Semivariogram range, in meters.

- sill:

  (`Float`) Semivariogram sill.

- nugget:

  (`Float`) Semivariogram nugget.

- max_distance:

  (`Float`) Radius which determines which features are included in each
  pixel's computation, in meters. Defaults to the semivariogram's range.
  Optional.

- reducer:

  (`Reducer`) Reducer used to collapse the 'propertyName' value of
  overlapping points into a single value. Optional.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `FeatureCollection.kriging`.
