# Download an image as a terra raster

Computes the pixels of an Earth Engine image over a region and returns a
[`terra::SpatRaster`](https://rspatial.github.io/terra/reference/SpatRaster-class.html).
Large areas are split into chunks that fit the limits of the Earth
Engine `computePixels` endpoint (48 MB and 32K pixels per side),
downloaded in parallel, and assembled into one raster.

## Usage

``` r
gee_as_terra(
  x,
  region,
  scale = NULL,
  resolution = NULL,
  crs = NULL,
  bands = NULL,
  na_value = NULL,
  file = NULL,
  overwrite = FALSE,
  max_active = gee_option("max_active", 4L),
  quiet = NULL
)
```

## Arguments

- x:

  An Earth Engine `Image`. For an `ImageCollection`, reduce it first
  (e.g. with
  [`gee_image_collection_median()`](https://cidree.github.io/gee4r/reference/gee_image_collection_median.md),
  [`gee_image_collection_mosaic()`](https://cidree.github.io/gee4r/reference/gee_image_collection_mosaic.md)
  or
  [`gee_collection_first()`](https://cidree.github.io/gee4r/reference/gee_collection_first.md)).

- region:

  Area to download: an sf/sfc object, a bounding box
  ([`sf::st_bbox()`](https://r-spatial.github.io/sf/reference/st_bbox.html),
  [`terra::SpatExtent`](https://rspatial.github.io/terra/reference/SpatExtent-class.html)
  or `c(xmin, ymin, xmax, ymax)` in longitude/latitude), a
  `duckspatial_df`, or an Earth Engine geometry, feature or feature
  collection (its bounding box is computed on the server).

- scale:

  Pixel size in meters, as in Earth Engine. For geographic coordinate
  systems it is converted to degrees at the equator.

- resolution:

  Pixel size in units of `crs` (alternative to `scale`).

- crs:

  Coordinate reference system of the output, e.g. `"EPSG:32630"`.
  Defaults to the CRS of `region`, or EPSG:4326.

- bands:

  Optional band names to download (all bands by default).

- na_value:

  Optional value to write in masked pixels. When given, masked pixels
  are set to this value on the server and flagged as `NA`.

- file:

  Optional path to write the result (any format supported by
  [`terra::writeRaster()`](https://rspatial.github.io/terra/reference/writeRaster.html)).
  By default the raster stays in temporary files.

- overwrite:

  Logical. Overwrite `file` if it exists?

- max_active:

  Maximum number of parallel requests.

- quiet:

  Logical. Suppress the progress bar and messages?

## Value

A
[`terra::SpatRaster`](https://rspatial.github.io/terra/reference/SpatRaster-class.html).

## See also

Other download:
[`gee_as_duckspatial()`](https://cidree.github.io/gee4r/reference/gee_as_duckspatial.md),
[`gee_as_sf()`](https://cidree.github.io/gee4r/reference/gee_as_sf.md),
[`gee_extract()`](https://cidree.github.io/gee4r/reference/gee_extract.md),
[`gee_get_info()`](https://cidree.github.io/gee4r/reference/gee_get_info.md),
[`gee_view_info()`](https://cidree.github.io/gee4r/reference/gee_view_info.md)

## Examples

``` r
if (FALSE) { # gee_is_initialized()
dem <- gee_image("USGS/SRTMGL1_003")
r <- gee_as_terra(dem, region = c(-4, 40, -3.5, 40.5), scale = 90)
terra::plot(r)
}
```
