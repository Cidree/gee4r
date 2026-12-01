# Returns a Projection with the given base coordinate system and the given transform between projec...

Returns a Projection with the given base coordinate system and the given
transform between projected coordinates and the base. If no transform is
specified, the identity transform is assumed.

## Usage

``` r
gee_algorithms_proj(crs, transform = NULL, transform_wkt = NULL)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- crs:

  (`Object`) The base coordinate reference system of this Projection,
  given as a well-known authority code (e.g., 'EPSG:4326') or a WKT
  string.

- transform:

  (`List<Object>`) The transform between projected coordinates and the
  base coordinate system, specified as a 2x3 affine transform matrix in
  row-major order: \[xScale, xShearing, xTranslation, yShearing, yScale,
  yTranslation\]. May not specify both this and 'transformWkt'.
  Optional.

- transform_wkt:

  (`String`) The transform between projected coordinates and the base
  coordinate system, specified as a WKT string. May not specify both
  this and 'transform'. Optional.

## Value

A lazy Earth Engine object of type `Projection`.

## Details

Calls the Earth Engine algorithm `Proj`.

**Deprecated**. Use Projection().
