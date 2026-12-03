# Export a table to Google Drive, Cloud Storage or an Earth Engine asset

Starts a batch task that computes a feature collection on the Earth
Engine servers and writes it to Google Drive, a Cloud Storage bucket or
an Earth Engine table asset, as `Export.table.toDrive()`,
`toCloudStorage()` and `toAsset()` do in the JavaScript and Python
clients. Use exports for tables too large for
[`gee_as_sf()`](https://cidree.github.io/gee4r/reference/gee_as_sf.md).
The task starts right away; follow it with
[`gee_task_status()`](https://cidree.github.io/gee4r/reference/gee_task.md)
or wait for it with
[`gee_task_wait()`](https://cidree.github.io/gee4r/reference/gee_task.md).

## Usage

``` r
gee_export_table_to_drive(
  x,
  description = "myExportTableTask",
  folder = NULL,
  prefix = NULL,
  file_format = "CSV",
  selectors = NULL,
  max_vertices = NULL,
  priority = NULL
)

gee_export_table_to_gcs(
  x,
  bucket,
  description = "myExportTableTask",
  prefix = NULL,
  file_format = "CSV",
  selectors = NULL,
  max_vertices = NULL,
  priority = NULL
)

gee_export_table_to_asset(
  x,
  asset_id,
  description = "myExportTableTask",
  overwrite = FALSE,
  max_vertices = NULL,
  priority = NULL
)
```

## Arguments

- x:

  A `FeatureCollection`, or a `Feature`, `Geometry` or any value
  accepted by
  [`gee_feature_collection()`](https://cidree.github.io/gee4r/reference/gee_feature_collection.md).

- description:

  Task name, shown in the task list.

- folder:

  Name of a Drive folder to write to (created if it does not exist).
  Defaults to the root of your Drive.

- prefix:

  File name prefix (Drive file name or Cloud Storage object name).
  Defaults to `description`.

- file_format:

  `"CSV"` (default), `"GeoJSON"`, `"KML"`, `"KMZ"`, `"SHP"` or
  `"TFRecord"`.

- selectors:

  Optional character vector of the properties to write. All properties
  by default.

- max_vertices:

  Optional maximum number of vertices per geometry. Geometries with more
  vertices are cut into pieces.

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

- overwrite:

  Logical. Overwrite the asset if it exists?

## Value

A `gee_task` object (see
[`gee_task_status()`](https://cidree.github.io/gee4r/reference/gee_task.md)).

## See also

Other export:
[`gee_export_image`](https://cidree.github.io/gee4r/reference/gee_export_image.md),
[`gee_task`](https://cidree.github.io/gee4r/reference/gee_task.md),
[`gee_task_download()`](https://cidree.github.io/gee4r/reference/gee_task_download.md)

## Examples

``` r
if (FALSE) { # gee_is_initialized()
countries <- gee_feature_collection("USDOS/LSIB_SIMPLE/2017") |>
  gee_collection_filter(gee_filter_eq("wld_rgn", "Europe"))
task <- gee_export_table_to_drive(
  countries,
  description = "europe",
  file_format = "GeoJSON",
  selectors = c("country_na", "country_co")
)
gee_task_wait(task)
}
```
