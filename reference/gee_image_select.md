# Select bands of an image

Select bands of an image

## Usage

``` r
gee_image_select(x, ..., new_names = NULL)
```

## Arguments

- x:

  An `Image`.

- ...:

  Band selectors: names, regular expressions or 0-based indices, either
  as separate arguments (`"B4", "B3"`) or as one vector or list
  (`c("B4", "B3")`). As in the JavaScript and Python clients, two
  vectors are interpreted as selectors and new names.

- new_names:

  Optional new names for the selected bands.

## Value

A lazy `Image`.

## See also

Other image helpers:
[`gee_image_clip()`](https://cidree.github.io/gee4r/reference/gee_image_clip.md),
[`gee_image_expression()`](https://cidree.github.io/gee4r/reference/gee_image_expression.md),
[`gee_image_rename()`](https://cidree.github.io/gee4r/reference/gee_image_rename.md)

## Examples

``` r
img <- gee_image("COPERNICUS/S2_SR_HARMONIZED/20240601T105031_20240601T105744_T30TVK")
gee_image_select(img, "B4", "B3", "B2")
#> <gee Image>
#> Image.select(input = Image.load(id =
#>   "COPERNICUS/S2_SR_HARMONIZED/20240601T105031_20240601T105744_T30TVK"),
#>   bandSelectors = ["B4", "B3", "B2"])
gee_image_select(img, c("B4", "B3", "B2"), c("red", "green", "blue"))
#> <gee Image>
#> Image.select(input = Image.load(id =
#>   "COPERNICUS/S2_SR_HARMONIZED/20240601T105031_20240601T105744_T30TVK"),
#>   bandSelectors = ["B4", "B3", "B2"], newNames = ["red", "green", "blue"])
```
