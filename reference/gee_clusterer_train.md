# Trains the Clusterer on a collection of features using the specified numeric properties of each f...

Trains the Clusterer on a collection of features using the specified
numeric properties of each feature as training data. The geometry of the
features is ignored.

## Usage

``` r
gee_clusterer_train(
  clusterer,
  features,
  input_properties = NULL,
  subsampling = NULL,
  subsampling_seed = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- clusterer:

  (`Clusterer`) An input Clusterer.

- features:

  (`FeatureCollection`) The collection to train on.

- input_properties:

  (`List<String>`) The list of property names to include as training
  data. Each feature must have all these properties, and their values
  must be numeric. This argument is optional if the input collection
  contains a 'band_order' property (as produced by Image.sample).
  Optional.

- subsampling:

  (`Float`) An optional subsampling factor, within (0, 1\]. Optional.
  Server default: `1`.

- subsampling_seed:

  (`Integer`) A randomization seed to use for subsampling. Optional.
  Server default: `0`.

## Value

A lazy Earth Engine object of type `Clusterer`.

## Details

Calls the Earth Engine algorithm `Clusterer.train`.
