# Compute an Earth Engine object and return its value

Evaluates the expression on the Earth Engine servers and returns the
result as an R value: numbers, strings, lists, and nested lists for
dictionaries and objects such as image or collection metadata.
Equivalent to `getInfo()` in the JavaScript and Python clients (also
available as `x$getInfo()`).

## Usage

``` r
gee_get_info(x, simplify = TRUE)
```

## Arguments

- x:

  An Earth Engine object.

- simplify:

  Logical. Simplify JSON arrays to R vectors (and matrices where
  possible)? If `FALSE`, arrays are returned as lists.

## Value

An R value. Lists (dictionaries, arrays of objects and the metadata of
images, collections and features) have class `gee_info`: they behave as
normal lists, but print as a tree (see
[`print.gee_info()`](https://cidree.github.io/gee4r/reference/gee_info.md)).
Use
[`gee_view_info()`](https://cidree.github.io/gee4r/reference/gee_view_info.md)
to browse them interactively and
[`unclass()`](https://rdrr.io/r/base/class.html) to get the plain list.

## Details

Results are limited in size by Earth Engine (computations time out after
a few minutes and responses cannot be larger than a few MB). Use
[`gee_as_terra()`](https://cidree.github.io/gee4r/reference/gee_as_terra.md)
for pixels and
[`gee_as_sf()`](https://cidree.github.io/gee4r/reference/gee_as_sf.md)
for features.

## See also

Other download:
[`gee_as_duckspatial()`](https://cidree.github.io/gee4r/reference/gee_as_duckspatial.md),
[`gee_as_sf()`](https://cidree.github.io/gee4r/reference/gee_as_sf.md),
[`gee_as_terra()`](https://cidree.github.io/gee4r/reference/gee_as_terra.md),
[`gee_extract()`](https://cidree.github.io/gee4r/reference/gee_extract.md),
[`gee_view_info()`](https://cidree.github.io/gee4r/reference/gee_view_info.md)

## Examples

``` r
if (FALSE) { # gee_is_initialized()
gee_number(1)$add(2) |> gee_get_info()
gee_image("USGS/SRTMGL1_003") |> gee_image_band_names() |> gee_get_info()

# Metadata prints as a tree
info <- gee_image("USGS/SRTMGL1_003") |> gee_get_info()
info
info$bands[[1]]$crs
}
```
