# Returns the contents of the blob as a String

Returns the contents of the blob as a String.

## Usage

``` r
gee_blob_string(blob, encoding = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- blob:

  (`Blob`)

- encoding:

  (`String`) The character set encoding to use when decoding the blob.
  Options include, but are not limited to: - \`US-ASCII\` - \`UTF-8\` -
  \`UTF-16\` Optional.

## Value

A lazy Earth Engine object of type `String`.

## Details

Calls the Earth Engine algorithm `Blob.string`.
