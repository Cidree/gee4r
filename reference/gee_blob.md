# Loads a Blob from a Google Cloud Storage URL

Loads a Blob from a Google Cloud Storage URL.

## Usage

``` r
gee_blob(url)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- url:

  (`String`) The Blob's Google Cloud Storage URL. The bucket metadata
  must be accessible (requires the \`storage.buckets.get\` permission
  which is provided by the role "Storage Legacy Bucket Reader" among
  others, see
  https://cloud.google.com/storage/docs/access-control/iam-roles) and
  the bucket must be located in the US multi-region, a dual-region
  including US-CENTRAL1, or the US-CENTRAL1 region.

## Value

A lazy Earth Engine object of type `Blob`.

## Details

Calls the Earth Engine algorithm `Blob`.
