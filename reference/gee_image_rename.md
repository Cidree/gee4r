# Rename the bands of an image

Rename the bands of an image

## Usage

``` r
gee_image_rename(x, ...)
```

## Arguments

- x:

  An `Image`.

- ...:

  New names, as separate arguments or as one vector or list.

## Value

A lazy `Image`.

## See also

Other image helpers:
[`gee_image_clip()`](https://cidree.github.io/gee4r/reference/gee_image_clip.md),
[`gee_image_expression()`](https://cidree.github.io/gee4r/reference/gee_image_expression.md),
[`gee_image_select()`](https://cidree.github.io/gee4r/reference/gee_image_select.md)

## Examples

``` r
gee_image("USGS/SRTMGL1_003") |>
  gee_image_rename("dem")
#> <gee Image>
#> Image.rename(input = Image.load(id = "USGS/SRTMGL1_003"), names = ["dem"])
```
