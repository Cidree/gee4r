# Follow, list and cancel export tasks

Exports run as batch tasks on the Earth Engine servers.
`gee_task_status()` gets the current state of a task, `gee_task_list()`
lists your recent tasks, `gee_task_cancel()` cancels a task, and
`gee_task_wait()` waits until a task finishes.

## Usage

``` r
gee_task_status(task)

gee_task_list(state = NULL, n = Inf)

gee_task_cancel(task)

gee_task_wait(task, timeout = Inf, interval = 5, quiet = NULL)
```

## Arguments

- task:

  A task returned by an export function (e.g.
  [`gee_export_image_to_drive()`](https://cidree.github.io/gee4r/reference/gee_export_image.md)),
  a task id, or an operation name
  (`"projects/<project>/operations/<id>"`).

- state:

  Optional character vector: keep only the tasks in these states.

- n:

  Maximum number of tasks to return (most recent first).

- timeout:

  Maximum time to wait, in seconds. An error is raised when the task has
  not finished by then (the task keeps running).

- interval:

  Seconds between status checks.

- quiet:

  Logical. Suppress progress messages? Defaults to the `gee4r.quiet`
  option.

## Value

- `gee_task_status()`, `gee_task_cancel()` and `gee_task_wait()`: a
  `gee_task` object, a list with the task `id`, operation `name`,
  `description`, `type`, `state`, `progress` (0 to 1), timestamps
  (`created`, `updated`, `started`), `eecu_seconds` (compute used),
  `destination_uris` (links to the outputs, once completed),
  `error_message` and the raw `operation`. Download the files of a
  completed Drive or Cloud Storage export with
  [`gee_task_download()`](https://cidree.github.io/gee4r/reference/gee_task_download.md).

- `gee_task_list()`: a data frame with one row per task.

## Details

The state of a task is one of `"READY"` (waiting in the queue),
`"RUNNING"`, `"COMPLETED"`, `"FAILED"`, `"CANCEL_REQUESTED"` or
`"CANCELLED"`, as in the Earth Engine Code Editor.

`gee_task_wait()` raises an error when the task fails or is cancelled,
with the error message from the server.

## See also

Other export:
[`gee_export_image`](https://cidree.github.io/gee4r/reference/gee_export_image.md),
[`gee_export_table`](https://cidree.github.io/gee4r/reference/gee_export_table.md),
[`gee_task_download()`](https://cidree.github.io/gee4r/reference/gee_task_download.md)

## Examples

``` r
if (FALSE) { # gee_is_initialized()
gee_task_list(state = "RUNNING")

task <- gee_image("USGS/SRTMGL1_003") |>
  gee_export_image_to_drive("dem", region = c(-4, 40, -3.5, 40.5), scale = 90)
gee_task_status(task)
gee_task_wait(task)
}
```
