# Renames the bands of an image by applying a regular expression replacement to the current band names

Renames the bands of an image by applying a regular expression
replacement to the current band names. Any bands not matched by the
regex will be copied over without renaming.

## Usage

``` r
gee_image_regexp_rename(input, regex, replacement, all = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- input:

  (`Image<unknown bands>`) The image containing the bands to rename.

- regex:

  (`String`) A regular expression to match in each band name.

- replacement:

  (`String`) The text with which to replace each match. Supports \$n
  syntax for captured values.

- all:

  (`Boolean`) If true, all matches in a given string will be replaced.
  Otherwise, only the first match in each string will be replaced.
  Optional. Server default: `true`.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.regexpRename`.
