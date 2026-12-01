# Create Earth Engine primitive values

Create Earth Engine numbers, strings, lists, dictionaries and dates, or
cast an Earth Engine object (e.g. the result of `Dictionary.get`) to one
of these types, so that their methods become available.

## Usage

``` r
gee_number(x)

gee_string(x)

gee_list(x)

gee_dictionary(x = list())

gee_date(x, tz = NULL)
```

## Arguments

- x:

  A value or an Earth Engine object.

- tz:

  Optional time zone of a date string, e.g. `"Europe/Madrid"`.

## Value

A lazy Earth Engine object.

## See also

Other constructors:
[`gee_feature()`](https://cidree.github.io/gee4r/reference/gee_feature.md),
[`gee_feature_collection()`](https://cidree.github.io/gee4r/reference/gee_feature_collection.md),
[`gee_geometry()`](https://cidree.github.io/gee4r/reference/gee_geometry.md),
[`gee_geometry_constructors`](https://cidree.github.io/gee4r/reference/gee_geometry_constructors.md),
[`gee_image()`](https://cidree.github.io/gee4r/reference/gee_image.md),
[`gee_image_collection()`](https://cidree.github.io/gee4r/reference/gee_image_collection.md)

## Examples

``` r
gee_number(1)
#> <gee Number>
#> 1
gee_list(c("B4", "B3", "B2"))
#> <gee List>
#> ["B4", "B3", "B2"]
gee_dictionary(list(a = 1, b = "x"))
#> <gee Dictionary>
#> {a: 1, b: "x"}
gee_date("2024-06-01")
#> <gee Date>
#> Date(value = "2024-06-01")
gee_date(as.Date("2024-06-01"))
#> <gee Date>
#> Date(value = 1.7172e+12)
```
