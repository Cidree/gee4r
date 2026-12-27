# Animated GIF and filmstrip of an image collection

`gee_video_thumbnail_url()` renders the images of a collection as the
frames of an animated GIF, and `gee_filmstrip_thumbnail_url()` as one
image with the frames stacked vertically, like `getVideoThumbURL()` and
`getFilmstripThumbURL()` in the JavaScript and Python clients. The URL
can be opened without credentials. Anyone with the URL can use it, and
the requests are billed to your project: share it only with people you
trust.

## Usage

``` r
gee_video_thumbnail_url(
  x,
  vis = list(),
  region = NULL,
  dimensions = NULL,
  scale = NULL,
  crs = NULL,
  crs_transform = NULL,
  frames_per_second = NULL
)

gee_filmstrip_thumbnail_url(
  x,
  vis = list(),
  region = NULL,
  dimensions = NULL,
  scale = NULL,
  crs = NULL,
  crs_transform = NULL,
  format = c("png", "jpg")
)
```

## Arguments

- x:

  An `ImageCollection`.

- vis:

  Named list of visualization parameters (`bands`, `min`, `max`, `gain`,
  `bias`, `gamma`, `palette`, `opacity`, `force_rgb_output`, `classes`).
  With `stretch = "percentile"`, all the frames share one range,
  computed in `region`, as in
  [`gee_map_collection()`](https://cidree.github.io/gee4r/reference/gee_map_collection.md).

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

- frames_per_second:

  Animation speed (frames per second).

- format:

  Image format of the filmstrip: `"png"` or `"jpg"`.

## Value

A URL (character string).

## Details

The visualization and region are applied to every image. The frames must
be RGB images: give three `bands`, or one band with a `palette`. Limit
the collection first (e.g. with
[`gee_collection_limit()`](https://cidree.github.io/gee4r/reference/gee_collection_limit.md)
or
[`gee_collection_filter_date()`](https://cidree.github.io/gee4r/reference/gee_collection_filter_date.md)):
Earth Engine renders at most a few hundred frames.

## See also

Other thumbnails:
[`gee_download_url()`](https://cidree.github.io/gee4r/reference/gee_download_url.md),
[`gee_thumbnail()`](https://cidree.github.io/gee4r/reference/gee_thumbnail.md),
[`gee_thumbnail_url()`](https://cidree.github.io/gee4r/reference/gee_thumbnail_url.md)

## Examples

``` r
if (FALSE) { # gee_is_initialized()
s2 <- gee_image_collection("COPERNICUS/S2_SR_HARMONIZED") |>
  gee_collection_filter_bounds(c(-3.8, 40.3, -3.6, 40.5)) |>
  gee_collection_filter_date("2024-06-01", "2024-09-01") |>
  gee_collection_limit(10)
gee_video_thumbnail_url(
  s2,
  vis = list(bands = c("B4", "B3", "B2"), min = 0, max = 3000),
  region = c(-3.8, 40.3, -3.6, 40.5),
  dimensions = 400,
  frames_per_second = 2
)
}
```
