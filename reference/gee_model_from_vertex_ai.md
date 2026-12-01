# Returns an ee.Model from a description of a Vertex AI model endpoint

Returns an ee.Model from a description of a Vertex AI model endpoint.
(See https://cloud.google.com/vertex-ai).

## Usage

``` r
gee_model_from_vertex_ai(
  endpoint,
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
  output_multiplier = NULL,
  max_payload_bytes = NULL,
  payload_format = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- endpoint:

  (`String`) The endpoint name for predictions.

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

- max_payload_bytes:

  (`Long`) The prediction payload size limit in bytes. Defaults to 1.5MB
  (1500000 bytes.) Optional.

- payload_format:

  (`String`) The payload format of entries in prediction requests and
  responses. One of: \['SERIALIZED_TF_TENSORS', 'RAW_JSON', 'ND_ARRAYS',
  'GRPC_TF_TENSORS', 'GRPC_SERIALIZED_TF_TENSORS', 'GRPC_TF_EXAMPLES'\].
  Defaults to 'SERIALIZED_TF_TENSORS'. Optional.

## Value

A lazy Earth Engine object of type `Model`.

## Details

Calls the Earth Engine algorithm `Model.fromVertexAi`.
