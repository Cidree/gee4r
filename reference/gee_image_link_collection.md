# Links the source image to a matching image from an image collection

Links the source image to a matching image from an image collection.
\<p\>Any specified bands or metadata will be added to the source image
from the image found in the collection, and if the bands or metadata are
already present they will be overwritten. If a matching image is not
found, any new or updated bands will be fully masked and any new or
updated metadata will be null. The output footprint will be the same as
the source image footprint. \<p\>A match is determined if the source
image and an image in the collection have a specific equivalent metadata
property. If more than one collection image would match, the collection
image selected is arbitrary. By default, images are matched on their
'system:index' metadata property. \<p\>This linking function is a
convenience method for adding bands to a target image based on a
specified shared metadata property and is intended to support linking
collections that apply different processing/product generation to the
same source imagery. For more expressive linking known as 'joining', see
https://developers.google.com/earth-engine/guides/joins_intro.

## Usage

``` r
gee_image_link_collection(
  input,
  image_collection,
  linked_bands = NULL,
  linked_properties = NULL,
  match_property_name = NULL
)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- input:

  (`Image<unknown bands>`) The source image a matching image in the
  collection will be linked to.

- image_collection:

  (`ImageCollection`) The image collection searched to extract an image
  matching the source.

- linked_bands:

  (`Object`) A band name or list of band names to add or update from the
  matching image. Optional.

- linked_properties:

  (`Object`) A metadata property or list of properties to add or update
  from the matching image. Optional.

- match_property_name:

  (`String`) The metadata property name to use as a match criteria.
  Optional. Server default: `"system:index"`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.linkCollection`.
