# Export an image to Google Drive, Cloud Storage or an Earth Engine asset

Starts a batch task that computes an image on the Earth Engine servers
and writes it to Google Drive, a Cloud Storage bucket or an Earth Engine
asset, as `Export.image.toDrive()`, `toCloudStorage()` and `toAsset()`
do in the JavaScript and Python clients. Use exports for outputs too
large for
[`gee_as_terra()`](https://cidree.github.io/gee4r/reference/gee_as_terra.md).
The task starts right away; follow it with
[`gee_task_status()`](https://cidree.github.io/gee4r/reference/gee_task.md)
or wait for it with
[`gee_task_wait()`](https://cidree.github.io/gee4r/reference/gee_task.md).

## Usage

``` r
gee_export_image_to_drive(
  x,
  description = "myExportImageTask",
  folder = NULL,
  prefix = NULL,
  region = NULL,
  scale = NULL,
  crs = NULL,
  crs_transform = NULL,
  dimensions = NULL,
  max_pixels = NULL,
  file_format = "GeoTIFF",
  cloud_optimized = FALSE,
  no_data = NULL,
  file_dimensions = NULL,
  skip_empty_tiles = FALSE,
  shard_size = NULL,
  priority = NULL
)

gee_export_image_to_gcs(
  x,
  bucket,
  description = "myExportImageTask",
  prefix = NULL,
  region = NULL,
  scale = NULL,
  crs = NULL,
  crs_transform = NULL,
  dimensions = NULL,
  max_pixels = NULL,
  file_format = "GeoTIFF",
  cloud_optimized = FALSE,
  no_data = NULL,
  file_dimensions = NULL,
  skip_empty_tiles = FALSE,
  shard_size = NULL,
  priority = NULL
)

gee_export_image_to_asset(
  x,
  asset_id,
  description = "myExportImageTask",
  pyramiding_policy = NULL,
  overwrite = FALSE,
  region = NULL,
  scale = NULL,
  crs = NULL,
  crs_transform = NULL,
  dimensions = NULL,
  max_pixels = NULL,
  shard_size = NULL,
  priority = NULL
)
```

## Arguments

- x:

  An `Image` or `ImageCollection`.

- description:

  Task name, shown in the task list.

- folder:

  Name of a Drive folder to write to (created if it does not exist).
  Defaults to the root of your Drive.

- prefix:

  File name prefix (Drive file name or Cloud Storage object name).
  Defaults to `description`.

- region:

  Area to export: a `Geometry`, or any value accepted by
  [`gee_geometry()`](https://cidree.github.io/gee4r/reference/gee_geometry.md)
  (sf/sfc object,
  [`sf::st_bbox()`](https://r-spatial.github.io/sf/reference/st_bbox.html),
  [`terra::SpatExtent`](https://rspatial.github.io/terra/reference/SpatExtent-class.html),
  `c(xmin, ymin, xmax, ymax)` in degrees, GeoJSON). Defaults to the
  footprint of the image.

- scale:

  Resolution in meters per pixel. Defaults to the native resolution of
  the image.

- crs:

  CRS of the output, e.g. `"EPSG:32630"`. Defaults to the CRS of the
  image.

- crs_transform:

  Affine transform of the output: 6 numbers
  `c(x_scale, x_shearing, x_translation, y_shearing, y_scale, y_translation)`.
  Requires `crs`.

- dimensions:

  Output size in pixels: one number (maximum dimension),
  `c(width, height)`, or a string `"WIDTHxHEIGHT"`.

- max_pixels:

  Maximum number of pixels to export. The task fails if the export
  covers more. The server default is 1e8.

- file_format:

  `"GeoTIFF"` (default) or `"TFRecord"`. The Earth Engine names
  `"GEO_TIFF"` and `"TF_RECORD_IMAGE"` work too.

- cloud_optimized:

  Logical. Write Cloud Optimized GeoTIFFs?

- no_data:

  Optional value written to masked pixels of GeoTIFFs.

- file_dimensions:

  Size in pixels of each output file when the image is split into
  several files: one number (square) or `c(width, height)`. Must be a
  multiple of `shard_size`.

- skip_empty_tiles:

  Logical. Skip writing fully masked GeoTIFF tiles?

- shard_size:

  Size in pixels of the tiles the image is computed in (256 by default).

- priority:

  Optional task priority within the project, an integer between 0 and
  9999 (default 100).

- bucket:

  Name of the Cloud Storage bucket to write to.

- asset_id:

  Id of the destination asset: `"projects/<project>/assets/<path>"`, a
  legacy `"users/<user>/<path>"` id, or a path in the assets of the
  current project
  ([`gee_session()`](https://cidree.github.io/gee4r/reference/gee_session.md)),
  e.g. `"exports/dem"`.

- pyramiding_policy:

  How pyramid levels of an asset are computed: one of `"mean"`
  (default), `"sample"`, `"min"`, `"max"` or `"mode"`, or a named
  character vector by band, with `.default` for the other bands, e.g.
  `c(.default = "mean", landcover = "mode")`.

- overwrite:

  Logical. Overwrite the asset if it exists?

## Value

A `gee_task` object (see
[`gee_task_status()`](https://cidree.github.io/gee4r/reference/gee_task.md)),
or a list of them named by image id for an `ImageCollection`.

## Details

The region, scale and projection are applied to the image as the Python
client does: `crs` and `crs_transform` reproject it
(`Image.reproject()`, or `Image.setDefaultProjection()` when only `crs`
is given), and `region`, `scale` and `dimensions` clip and resample it
(`Image.clipToBoundsAndScale()`, or `Image.clip()` when only `region` is
given).

For an `ImageCollection`, one task is started per image. The id of the
image (its `system:index`) is added to the description and to the file
name prefix (`<prefix>_<image id>`). In `gee_export_image_to_asset()`,
`asset_id` is the image collection to write to, which must exist (see
[`gee_asset_create_collection()`](https://cidree.github.io/gee4r/reference/gee_asset_create_folder.md)),
and each image is saved as `<asset_id>/<image id>`.

## See also

Other export:
[`gee_export_table`](https://cidree.github.io/gee4r/reference/gee_export_table.md),
[`gee_task`](https://cidree.github.io/gee4r/reference/gee_task.md),
[`gee_task_download()`](https://cidree.github.io/gee4r/reference/gee_task_download.md)

## Examples

``` r
if (FALSE) { # gee_is_initialized()
dem <- gee_image("USGS/SRTMGL1_003")
task <- gee_export_image_to_drive(
  dem,
  description = "dem_madrid",
  folder = "gee4r",
  region = c(-4, 40, -3.5, 40.5),
  scale = 90
)
task
gee_task_wait(task)

# One task per image of a collection
region <- c(-3.72, 40.40, -3.68, 40.43)
tasks <- gee_image_collection("COPERNICUS/S2_SR_HARMONIZED") |>
  gee_collection_filter_bounds(region) |>
  gee_collection_filter_date("2024-07-01", "2024-07-10") |>
  gee_image_collection_select(c("B4", "B8")) |>
  gee_export_image_to_drive("s2", folder = "gee4r", region = region, scale = 10)
lapply(tasks, gee_task_wait)
}
```
