# Download URL of an image or a feature collection

Returns a URL to download a small image as GeoTIFF or NumPy files, or a
feature collection as CSV, GeoJSON, KML or KMZ, like `getDownloadURL()`
in the JavaScript and Python clients. The URL can be opened without
credentials. Anyone with the URL can use it, and the requests are billed
to your project: share it only with people you trust.

## Usage

``` r
gee_download_url(
  x,
  region = NULL,
  scale = NULL,
  crs = NULL,
  crs_transform = NULL,
  dimensions = NULL,
  bands = NULL,
  format = NULL,
  file_per_band = TRUE,
  name = NULL,
  selectors = NULL
)
```

## Arguments

- x:

  An `Image` or `FeatureCollection`.

- region, scale, crs, crs_transform, dimensions:

  Images only: area and pixel grid of the download (see
  [`gee_thumbnail_url()`](https://cidree.github.io/gee4r/reference/gee_thumbnail_url.md)).
  `scale` is ignored when `dimensions` is given.

- bands:

  Images only: names of the bands to download (all by default).

- format:

  For images: `"zip"` (GeoTIFF files in a zip file, the default),
  `"geotiff"` (one GeoTIFF file) or `"npy"` (NumPy). For feature
  collections: `"csv"` (the default), `"geojson"`, `"kml"` or `"kmz"`.

- file_per_band:

  Images with `format = "zip"` only: one GeoTIFF per band (`TRUE`, the
  default) or one multiband GeoTIFF (`FALSE`)?

- name:

  Base name of the downloaded files.

- selectors:

  Feature collections only: names of the properties to download (all by
  default).

## Value

A URL (character string).

## Details

Earth Engine limits these downloads to 32 MB (and 10000 pixels per side
for images). For larger data, use
[`gee_as_terra()`](https://cidree.github.io/gee4r/reference/gee_as_terra.md),
[`gee_as_sf()`](https://cidree.github.io/gee4r/reference/gee_as_sf.md)
or an export task (e.g.
[`gee_export_image_to_drive()`](https://cidree.github.io/gee4r/reference/gee_export_image.md)).

## See also

Other thumbnails:
[`gee_thumbnail()`](https://cidree.github.io/gee4r/reference/gee_thumbnail.md),
[`gee_thumbnail_url()`](https://cidree.github.io/gee4r/reference/gee_thumbnail_url.md),
[`gee_video_thumbnail_url()`](https://cidree.github.io/gee4r/reference/gee_video_thumbnail_url.md)

## Examples

``` r
if (FALSE) { # gee_is_initialized()
dem <- gee_image("USGS/SRTMGL1_003")
url <- gee_download_url(dem, region = c(-4, 40, -3.9, 40.1), scale = 90, format = "geotiff")
f <- tempfile(fileext = ".tif")
download.file(url, f, mode = "wb")
terra::rast(f)

countries <- gee_feature_collection("USDOS/LSIB_SIMPLE/2017")
gee_download_url(countries, format = "geojson", selectors = c("country_na", "wld_rgn"))
}
```
