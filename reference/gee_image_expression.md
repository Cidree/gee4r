# Evaluate an arithmetic expression on images

Computes a new image from an expression in the Earth Engine expression
language, as [`expression()`](https://rdrr.io/r/base/expression.html)
does in the JavaScript and Python clients. The bands of `x` are
available with `b()`, as `b(0)` or `b("B8")`. Other variables in the
expression are images supplied in `map`; their bands can be accessed as
`NAME.band_name` or `NAME[0]`.

## Usage

``` r
gee_image_expression(x, expression, map = NULL)
```

## Arguments

- x:

  An `Image`.

- expression:

  The expression, a string, e.g. `"(NIR - RED) / (NIR + RED)"` or
  `"b('B8') * 0.0001"`.

- map:

  Optional named list of the variables used in `expression`. Each value
  is converted with
  [`gee_image()`](https://cidree.github.io/gee4r/reference/gee_image.md),
  so numbers become constant images.

## Value

A lazy `Image`.

## See also

Other image helpers:
[`gee_image_clip()`](https://cidree.github.io/gee4r/reference/gee_image_clip.md),
[`gee_image_rename()`](https://cidree.github.io/gee4r/reference/gee_image_rename.md),
[`gee_image_select()`](https://cidree.github.io/gee4r/reference/gee_image_select.md)

## Examples

``` r
img <- gee_image("COPERNICUS/S2_SR_HARMONIZED/20240601T105031_20240601T105744_T30TVK")
gee_image_expression(
  img,
  "(NIR - RED) / (NIR + RED)",
  map = list(NIR = img$select("B8"), RED = img$select("B4"))
)
#> <gee Image>
#> Image.parseExpression(expression = "(NIR - RED) / (NIR + RED)", argName =
#>   "DEFAULT_EXPRESSION_IMAGE", vars = ["DEFAULT_EXPRESSION_IMAGE", "NIR",
#>   "RED"])(DEFAULT_EXPRESSION_IMAGE = Image.load(id =
#>   ...
img$expression("b('B8') * 0.0001")
#> <gee Image>
#> Image.parseExpression(expression = "b('B8') * 0.0001", argName =
#>   "DEFAULT_EXPRESSION_IMAGE", vars =
#>   ["DEFAULT_EXPRESSION_IMAGE"])(DEFAULT_EXPRESSION_IMAGE = Image.load(id =
#>   ...
```
