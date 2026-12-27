# Thumbnail URL of an image

Renders an image (or a mosaic of an image collection, or drawn features)
as a PNG or JPEG and returns a URL to it, like `getThumbURL()` in the
JavaScript and Python clients. The URL can be opened without
credentials, for example in a browser or with
[`utils::download.file()`](https://rdrr.io/r/utils/download.file.html).
Anyone with the URL can use it, and the requests are billed to your
project: share it only with people you trust. Use
[`gee_thumbnail()`](https://cidree.github.io/gee4r/reference/gee_thumbnail.md)
to download and plot it in one step.

## Usage

``` r
gee_thumbnail_url(
  x,
  vis = list(),
  region = NULL,
  dimensions = NULL,
  scale = NULL,
  crs = NULL,
  crs_transform = NULL,
  format = c("auto", "png", "jpg")
)
```

## Arguments

- x:

  An `Image`, `ImageCollection` (mosaicked), `FeatureCollection`,
  `Feature` or `Geometry` (drawn).

- vis:

  Named list of visualization parameters, as in
  [`gee_add_layer()`](https://cidree.github.io/gee4r/reference/gee_add_layer.md).
  For images: `bands`, `min`, `max`, `gain`, `bias`, `gamma`, `palette`,
  `opacity`, `force_rgb_output`, `classes`, and `stretch` (computed in
  `region`). For features: `color`, `point_radius`, `stroke_width`.

- region:

  Area to render: an sf/sfc object, a bounding box
  (`c(xmin, ymin, xmax, ymax)` in longitude/latitude,
  [`sf::st_bbox()`](https://r-spatial.github.io/sf/reference/st_bbox.html),
  [`terra::SpatExtent`](https://rspatial.github.io/terra/reference/SpatExtent-class.html)),
  a GeoJSON geometry or an Earth Engine geometry. By default, the whole
  image.

- dimensions:

  Size of the output in pixels: one number (the longest side),
  `c(width, height)` or `"WIDTHxHEIGHT"`.

- scale:

  Pixel size in meters.

- crs:

  Coordinate reference system of the output, e.g. `"EPSG:3857"`.

- crs_transform:

  Affine transform of the output grid (6 numbers), used with `crs`.

- format:

  Image format: `"auto"` (JPEG, or PNG when there are transparent
  pixels), `"png"` or `"jpg"`.

## Value

A URL (character string).

## Details

Thumbnails are meant for quick looks: Earth Engine limits them to about
32 MB and 10000 pixels per side. Use
[`gee_as_terra()`](https://cidree.github.io/gee4r/reference/gee_as_terra.md)
to download data.

## See also

[`gee_tile_url()`](https://cidree.github.io/gee4r/reference/gee_tile_url.md)
for interactive maps.

Other thumbnails:
[`gee_download_url()`](https://cidree.github.io/gee4r/reference/gee_download_url.md),
[`gee_thumbnail()`](https://cidree.github.io/gee4r/reference/gee_thumbnail.md),
[`gee_video_thumbnail_url()`](https://cidree.github.io/gee4r/reference/gee_video_thumbnail_url.md)

## Examples

``` r
if (FALSE) { # gee_is_initialized()
dem <- gee_image("USGS/SRTMGL1_003")
gee_thumbnail_url(
  dem,
  vis = list(min = 0, max = 3000, palette = c("black", "white")),
  region = c(-4, 40, -3, 41),
  dimensions = 512
)
}
```
