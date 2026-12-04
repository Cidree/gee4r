# Download and plot a thumbnail

Renders `x` with
[`gee_thumbnail_url()`](https://cidree.github.io/gee4r/reference/gee_thumbnail_url.md),
downloads the image and plots it. A quick way to look at an Earth Engine
image without making a map.

## Usage

``` r
gee_thumbnail(x, ..., file = NULL, format = c("png", "jpg"), plot = TRUE)
```

## Arguments

- x:

  An `Image`, `ImageCollection` (mosaicked), `FeatureCollection`,
  `Feature` or `Geometry`.

- ...:

  Arguments passed to
  [`gee_thumbnail_url()`](https://cidree.github.io/gee4r/reference/gee_thumbnail_url.md):
  `vis`, `region`, `dimensions`, `scale`, `crs`, `crs_transform`.

- file:

  Path of the downloaded image. A temporary file by default.

- format:

  Image format: `"png"` or `"jpg"`.

- plot:

  Logical. Plot the image (with
  [`terra::plotRGB()`](https://rspatial.github.io/terra/reference/plotRGB.html))?

## Value

The path of the downloaded image, invisibly.

## See also

Other thumbnails:
[`gee_download_url()`](https://cidree.github.io/gee4r/reference/gee_download_url.md),
[`gee_thumbnail_url()`](https://cidree.github.io/gee4r/reference/gee_thumbnail_url.md),
[`gee_video_thumbnail_url()`](https://cidree.github.io/gee4r/reference/gee_video_thumbnail_url.md)

## Examples

``` r
if (FALSE) { # gee_is_initialized()
dem <- gee_image("USGS/SRTMGL1_003")
gee_thumbnail(
  dem,
  vis = list(min = 0, max = 2500, palette = terrain.colors(10)),
  region = c(-10, 36, 4, 44),
  dimensions = 600
)
}
```
