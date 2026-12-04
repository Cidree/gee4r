# View the result of `gee_get_info()` interactively

Opens Earth Engine metadata as a collapsible tree in the RStudio or
Positron Viewer (or the browser), as `geemap` does in Jupyter. Useful
for large objects such as image collections, whose printed tree is
truncated. Requires the listviewer package.

## Usage

``` r
gee_view_info(x, mode = c("view", "tree", "code"), ...)
```

## Arguments

- x:

  An Earth Engine object (computed with
  `gee_get_info(x, simplify = FALSE)`), or the result of
  [`gee_get_info()`](https://cidree.github.io/gee4r/reference/gee_get_info.md).

- mode:

  Viewer mode: `"view"` (read-only tree), `"tree"` (editable tree) or
  `"code"` (JSON text).

- ...:

  Passed to
  [`listviewer::jsonedit()`](https://rdrr.io/pkg/listviewer/man/jsonedit.html).

## Value

An htmlwidget.

## See also

Other download:
[`gee_as_duckspatial()`](https://cidree.github.io/gee4r/reference/gee_as_duckspatial.md),
[`gee_as_sf()`](https://cidree.github.io/gee4r/reference/gee_as_sf.md),
[`gee_as_terra()`](https://cidree.github.io/gee4r/reference/gee_as_terra.md),
[`gee_extract()`](https://cidree.github.io/gee4r/reference/gee_extract.md),
[`gee_get_info()`](https://cidree.github.io/gee4r/reference/gee_get_info.md)

## Examples

``` r
if (FALSE) { # gee_is_initialized() && requireNamespace("listviewer", quietly = TRUE)
gee_image("USGS/SRTMGL1_003") |> gee_view_info()

info <- gee_image_collection("COPERNICUS/S2_SR_HARMONIZED")$limit(3) |>
  gee_get_info()
gee_view_info(info)
}
```
