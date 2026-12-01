# Print the result of `gee_get_info()` as a tree

Lists returned by
[`gee_get_info()`](https://cidree.github.io/gee4r/reference/gee_get_info.md)
(image, collection, feature metadata, dictionaries, ...) are printed as
a tree, similar to `geemap` and the Earth Engine Code Editor console.
Long lists and deep levels are truncated; use
[`gee_view_info()`](https://cidree.github.io/gee4r/reference/gee_view_info.md)
to browse the whole object interactively, or
[`unclass()`](https://rdrr.io/r/base/class.html) to get the plain list.

## Usage

``` r
# S3 method for class 'gee_info'
print(
  x,
  max_depth = NULL,
  max_items = NULL,
  width = getOption("width", 80),
  ...
)

# S3 method for class 'gee_info'
format(
  x,
  max_depth = NULL,
  max_items = NULL,
  width = getOption("width", 80),
  ...
)
```

## Arguments

- x:

  A `gee_info` object, as returned by
  [`gee_get_info()`](https://cidree.github.io/gee4r/reference/gee_get_info.md).

- max_depth:

  Maximum number of levels shown. Deeper elements are summarised in one
  line. Defaults to the `gee4r.info_max_depth` option (4).

- max_items:

  Maximum number of children shown for each element. Defaults to the
  `gee4r.info_max_items` option (10).

- width:

  Maximum width of the lines.

- ...:

  Ignored.

## Value

[`print()`](https://rdrr.io/r/base/print.html) returns `x` invisibly;
[`format()`](https://rdrr.io/r/base/format.html) returns a character
vector with the lines of the tree.

## Examples

``` r
info <- structure(
  list(
    type = "Image",
    id = "USGS/SRTMGL1_003",
    bands = list(list(
      id = "elevation",
      data_type = list(type = "PixelType", precision = "int", min = -32768, max = 32767),
      crs = "EPSG:4326"
    ))
  ),
  class = c("gee_info", "list")
)
info
#> Image USGS/SRTMGL1_003 (1 band)
#> ├─type: "Image"
#> ├─id: "USGS/SRTMGL1_003"
#> └─bands: List (1 element)
#>   └─[1]: "elevation", int ∈ [-32768, 32767], EPSG:4326
#>     ├─id: "elevation"
#>     ├─data_type: int ∈ [-32768, 32767]
#>     └─crs: "EPSG:4326"
print(info, max_depth = 1)
#> Image USGS/SRTMGL1_003 (1 band)
#> ├─type: "Image"
#> ├─id: "USGS/SRTMGL1_003"
#> └─bands: List (1 element)
```
