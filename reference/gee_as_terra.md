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

  An Earth Engine `Image` or `ImageCollection`.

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
[`terra::SpatRaster`](https://rspatial.github.io/terra/reference/SpatRaster-class.html),
with one layer per band, or per image and band for an `ImageCollection`.

## Details

For an `ImageCollection`, every image is downloaded over the same grid
and the result has one layer per image and band, named
`<image id>_<band>` (the image id is its `system:index`). The dates of
the images (`system:time_start`, in UTC) are set as the
[`terra::time()`](https://rspatial.github.io/terra/reference/time.html)
of the layers when all the images have one. Functions that compute new
images, such as `normalizedDifference()`, drop the date: keep it with
[`gee_element_copy_properties()`](https://cidree.github.io/gee4r/reference/gee_element_copy_properties.md)
(see the examples). Filter the collection by `region` and dates first,
since each image takes at least one request.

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

# NDVI time series: one layer per image, with dates
region <- c(-3.72, 40.40, -3.68, 40.43)
ndvi <- gee_image_collection("COPERNICUS/S2_SR_HARMONIZED") |>
  gee_collection_filter_bounds(region) |>
  gee_collection_filter_date("2024-07-01", "2024-07-10") |>
  gee_collection_map(\(img) {
    img$normalizedDifference(c("B8", "B4"))$
      rename("ndvi")$
      copyProperties(img, list("system:time_start"))
  }) |>
  gee_as_terra(region = region, scale = 20)
terra::time(ndvi)
}
```
