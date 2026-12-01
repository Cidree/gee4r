# Makes a new collection that is a copy of the images in primary, adding all the bands from the ima...

Makes a new collection that is a copy of the images in primary, adding
all the bands from the image in secondary with a matching ID. If there
are no matching IDs, the resulting collection will be empty. This is
equivalent to an inner join on ID with merging of the bands of the
result. \<p\>Note that this algorithm assumes that for a matching pair
of inputs, both have the same footprint and metadata.

## Usage

``` r
gee_image_collection_combine(primary, secondary, overwrite = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- primary:

  (`ImageCollection`) The primary collection to join.

- secondary:

  (`ImageCollection`) The secondary collection to join.

- overwrite:

  (`Boolean`) If true, bands with the same name will get overwritten. If
  false, bands with the same name will be renamed. Optional. Server
  default: `false`.

## Value

A lazy Earth Engine object of type `ImageCollection`.

## Details

Calls the Earth Engine algorithm `ImageCollection.combine`.
