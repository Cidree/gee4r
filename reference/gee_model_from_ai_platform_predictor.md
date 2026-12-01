# Returns an ee.Model from a description of an AI Platform prediction model

Returns an ee.Model from a description of an AI Platform prediction
model. (See https://cloud.google.com/ml-engine/).

## Usage

``` r
gee_model_from_ai_platform_predictor(
  project_name = NULL,
  project_id = NULL,
  model_name = NULL,
  version = NULL,
  region = NULL,
  input_properties = NULL,
  input_type_override = NULL,
  input_shapes = NULL,
  proj = NULL,
  fix_input_proj = NULL,
  input_tile_size = NULL,
  input_overlap_size = NULL,
  output_tile_size = NULL,
  output_bands = NULL,
  output_properties = NULL,
  output_multiplier = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- project_name:

  (`Object`) The Google Cloud project that owns the model. Deprecated:
  use "projectId" instead. Optional.

- project_id:

  (`String`) The ID of the Google Cloud project that owns the model.
  Optional.

- model_name:

  (`String`) The name of the model. Optional.

- version:

  (`String`) The model version. Defaults to the AI Platform default
  model version. Optional.

- region:

  (`String`) The model deployment region. Defaults to "us-central1".
  Optional.

- input_properties:

  (`List<String>`) Properties passed with each prediction instance.
  Image predictions are tiled, so these properties will be replicated
  into each image tile instance. Defaults to no properties. Optional.

- input_type_override:

  (`Dictionary<PixelType>`) Types to which model inputs will be coerced
  if specified. Both Image bands and Image/Feature properties are valid.
  Optional.

- input_shapes:

  (`Dictionary<List<Integer>>`) The fixed shape of input array bands.
  For each array band not specified, the fixed array shape will be
  automatically deduced from a non-masked pixel. Optional.

- proj:

  (`Projection`) The input projection at which to sample all bands.
  Defaults to the default projection of an image's first band. Optional.

- fix_input_proj:

  (`Boolean`) If true, pixels will be sampled in a fixed projection
  specified by 'proj'. The output projection is used otherwise. Defaults
  to false. Optional.

- input_tile_size:

  (`List<Integer>`) Rectangular dimensions of pixel tiles passed in to
  prediction instances. Required for image predictions. Optional.

- input_overlap_size:

  (`List<Integer>`) Amount of adjacent-tile overlap in X/Y along each
  edge of pixel tiles passed in to prediction instances. Defaults to
  \[0, 0\]. Optional.

- output_tile_size:

  (`List<Integer>`) Rectangular dimensions of pixel tiles returned from
  AI Platform. Defaults to the value in 'inputTileSize'. Optional.

- output_bands:

  (`Dictionary<Dictionary<Object>>`) A map from output band names to a
  dictionary of output band info. Valid band info fields are 'type' and
  'dimensions'. 'type' should be an ee.PixelType describing the output
  band, and 'dimensions' is an optional integer with the number of
  dimensions in that band, e.g., "outputBands: {'p': {'type':
  ee.PixelType.int8(), 'dimensions': 1}}". Required for image
  predictions. Optional.

- output_properties:

  (`Dictionary<Dictionary<Object>>`) A map from output property names to
  a dictionary of output property info. Valid property info fields are
  'type' and 'dimensions'. 'type' should be an ee.PixelType describing
  the output property, and 'dimensions' is an optional integer with the
  number of dimensions for that property if it is an array, e.g.,
  "outputProperties: {'p': {'type': ee.PixelType.int8(), 'dimensions':
  1}}". Required for predictions from FeatureCollections. Optional.

- output_multiplier:

  (`Float`) An approximation to the increase in data volume for the
  model outputs over the model inputs. If specified this must be \>= 1.
  This is only needed if the model produces more data than it consumes,
  e.g., a model that takes 5 bands and produces 10 outputs per pixel.
  Optional.

## Value

A lazy Earth Engine object of type `Model`.

## Details

Calls the Earth Engine algorithm `Model.fromAiPlatformPredictor`.

**Deprecated**. Cloud AI Platform is deprecated migrate to Vertex AI:
https://developers.google.com/earth-engine/guides/ee-vertex-migrate
