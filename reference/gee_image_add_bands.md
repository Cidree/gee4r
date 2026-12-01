# Returns an image containing all bands copied from the first input and selected bands from the sec...

Returns an image containing all bands copied from the first input and
selected bands from the second input, optionally overwriting bands in
the first image with the same name. The new image has the metadata and
footprint from the first input image.

## Usage

``` r
gee_image_add_bands(dst_img, src_img, names = NULL, overwrite = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- dst_img:

  (`Image<unknown bands>`) An image into which to copy bands.

- src_img:

  (`Image<unknown bands>`) An image containing bands to copy.

- names:

  (`List<String>`) Optional list of band names to copy. If names is
  omitted, all bands from srcImg will be copied over. Optional.

- overwrite:

  (`Boolean`) If true, bands from \`srcImg\` will override bands with
  the same names in \`dstImg\`. Otherwise the new band will be renamed
  with a numerical suffix (\`foo\` to \`foo_1\` unless \`foo_1\` exists,
  then \`foo_2\` unless it exists, etc). Optional. Server default:
  `false`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.addBands`.
