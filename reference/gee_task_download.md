# Download the files of an export task

Downloads the files that a completed export task wrote to Google Drive
or Cloud Storage (see
[`gee_export_image_to_drive()`](https://cidree.github.io/gee4r/reference/gee_export_image.md),
[`gee_export_table_to_gcs()`](https://cidree.github.io/gee4r/reference/gee_export_table.md),
...). Large images are split by Earth Engine into several GeoTIFF tiles
(`prefix-0000000000-0000000000.tif`, ...); all of them are downloaded.
Read them with
[`terra::rast()`](https://rspatial.github.io/terra/reference/rast.html)
(or
[`terra::vrt()`](https://rspatial.github.io/terra/reference/vrt.html)
for several tiles) and tables with
[`sf::read_sf()`](https://r-spatial.github.io/sf/reference/st_read.html).

## Usage

``` r
gee_task_download(
  task,
  path = ".",
  prefix = NULL,
  overwrite = FALSE,
  wait = TRUE,
  quiet = NULL
)
```

## Arguments

- task:

  A task returned by an export function (e.g.
  [`gee_export_image_to_drive()`](https://cidree.github.io/gee4r/reference/gee_export_image.md)),
  a task id, or an operation name
  (`"projects/<project>/operations/<id>"`).

- path:

  Directory to write the files to. Created if it does not exist.

- prefix:

  File name prefix of the exported files. Defaults to the prefix of the
  export (for tasks started in this session) or the task description.

- overwrite:

  Logical. Overwrite existing local files?

- wait:

  Logical. Wait for the task to finish first (with
  [`gee_task_wait()`](https://cidree.github.io/gee4r/reference/gee_task.md))?
  When `FALSE`, a task that has not completed is an error.

- quiet:

  Logical. Suppress progress messages? Defaults to the `gee4r.quiet`
  option.

## Value

A character vector with the paths of the downloaded files.

## Details

Files are found by listing the destination: the Drive folder the task
wrote to (given by the task), or the bucket, keeping the files whose
name starts with the file name prefix and that were created after the
task was. For tasks started in this session the prefix is known; for
tasks given by id, it defaults to the task description, which is also
the default prefix of the export functions.

## Credentials

Cloud Storage downloads use the same credentials as Earth Engine (the
`cloud-platform` scope).

Google Drive needs the Drive scope
(`https://www.googleapis.com/auth/drive.readonly`), which is not
requested by default, and the Google Drive API enabled in your Cloud
project. Google does not let the gcloud CLI request Drive scopes ("This
app is blocked"), so log in with an OAuth client of your own:

1.  In the Google Cloud console of your project, enable the Google Drive
    API.

2.  In "Google Auth Platform", set up the consent screen (audience
    "External", publishing status "Testing") and add your account as a
    test user.

3.  Create a client of type "Desktop app" and download its JSON file.

4.  Log in once:
    `gee_auth(client = "client_secret.json", scopes = gee_scopes(drive = TRUE))`.
    The credentials are saved and used by
    [`gee_initialize()`](https://cidree.github.io/gee4r/reference/gee_initialize.md)
    in later sessions.

Google warns that the app is not verified: it is your own client, so
continue. While the client is in "Testing", Google expires its logins
after 7 days; log in again then.

gcloud also accepts your own client:
`gcloud auth application-default login --client-id-file=client_secret.json --scopes=https://www.googleapis.com/auth/cloud-platform,https://www.googleapis.com/auth/drive.readonly`.

## See also

Other export:
[`gee_export_image`](https://cidree.github.io/gee4r/reference/gee_export_image.md),
[`gee_export_table`](https://cidree.github.io/gee4r/reference/gee_export_table.md),
[`gee_task`](https://cidree.github.io/gee4r/reference/gee_task.md)

## Examples

``` r
if (FALSE) { # gee_is_initialized()
task <- gee_image("USGS/SRTMGL1_003") |>
  gee_export_image_to_gcs(
    bucket = "my-bucket",
    description = "dem_madrid",
    region = c(-4, 40, -3.5, 40.5),
    scale = 90
  )
files <- gee_task_download(task, path = tempdir())
terra::rast(files)
}
```
