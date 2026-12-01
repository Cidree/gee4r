# Loads a GeoTIFF as an Image

Loads a GeoTIFF as an Image.

## Usage

``` r
gee_image_load_geo_tiff(uri)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- uri:

  (`String`) The Cloud Storage URI of the GeoTIFF to load. The bucket
  metadata must be accessible (requires the \`storage.buckets.get\`
  permission which is provided by the role "Storage Legacy Bucket
  Reader" among others, see
  https://cloud.google.com/storage/docs/access-control/iam-roles) and
  the bucket must be located in the US multi-region, a dual-region
  including US-CENTRAL1, or the US-CENTRAL1 region.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.loadGeoTIFF`.
