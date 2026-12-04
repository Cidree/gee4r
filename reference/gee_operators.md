# Operators and math functions on Earth Engine objects

`Image` and `Number` objects work with the usual R operators and math
functions. Each one builds the matching Earth Engine algorithm, so
`nir - red` is the same as `gee_image_subtract(nir, red)`.

|  |  |
|----|----|
| R | Earth Engine |
| `+`, `-`, `*`, `/`, `^`, `%%` | `add`, `subtract`, `multiply`, `divide`, `pow`, `mod` |
| `%/%` | `divide` followed by `floor` |
| `==`, `!=`, `<`, `<=`, `>`, `>=` | `eq`, `neq`, `lt`, `lte`, `gt`, `gte` |
| `&`, \` | `, `!\` |
| `-x` | `multiply(x, -1)` |
| [`abs()`](https://rdrr.io/r/base/MathFun.html), [`sign()`](https://rdrr.io/r/base/sign.html), [`sqrt()`](https://rdrr.io/r/base/MathFun.html), [`exp()`](https://rdrr.io/r/base/Log.html) | `abs`, `signum`, `sqrt`, `exp` |
| [`floor()`](https://rdrr.io/r/base/Round.html), [`ceiling()`](https://rdrr.io/r/base/Round.html), [`round()`](https://rdrr.io/r/base/Round.html) | `floor`, `ceil`, `round` |
| [`log()`](https://rdrr.io/r/base/Log.html), [`log10()`](https://rdrr.io/r/base/Log.html), [`log2()`](https://rdrr.io/r/base/Log.html), [`log1p()`](https://rdrr.io/r/base/Log.html) | `log`, `log10` (`log(x, base)` divides by `log(base)`) |
| [`cos()`](https://rdrr.io/r/base/Trig.html), [`sin()`](https://rdrr.io/r/base/Trig.html), [`tan()`](https://rdrr.io/r/base/Trig.html), [`acos()`](https://rdrr.io/r/base/Trig.html), [`asin()`](https://rdrr.io/r/base/Trig.html), [`atan()`](https://rdrr.io/r/base/Trig.html), [`cosh()`](https://rdrr.io/r/base/Hyperbolic.html), [`sinh()`](https://rdrr.io/r/base/Hyperbolic.html), [`tanh()`](https://rdrr.io/r/base/Hyperbolic.html) | same names |
| [`gamma()`](https://rdrr.io/r/base/Special.html), [`digamma()`](https://rdrr.io/r/base/Special.html), [`trigamma()`](https://rdrr.io/r/base/Special.html) | same names |

The result is an `Image` when any of the arguments is an `Image`, and a
`Number` when both are numbers (an Earth Engine `Number` or a single R
number). Earth Engine applies image operations band by band, so both
images need the same number of bands, or one of them must have a single
band.

Operators do not work on other types: map a function over an
`ImageCollection` with
[`gee_collection_map()`](https://cidree.github.io/gee4r/reference/gee_collection_map.md),
and use the `gee_*()` functions for strings, lists and dictionaries.
[`round()`](https://rdrr.io/r/base/Round.html) only rounds to whole
numbers, and functions without an Earth Engine equivalent (e.g.
[`trunc()`](https://rdrr.io/r/base/Round.html),
[`cumsum()`](https://rdrr.io/r/base/cumsum.html)) give an error.

## Value

A lazy Earth Engine `Image`, or a `Number` when no argument is an image.
Nothing is computed until the result is requested.

## Examples

``` r
if (FALSE) { # \dontrun{
gee_initialize()
s2 <- gee_image_collection("COPERNICUS/S2_SR_HARMONIZED") |>
  gee_collection_filter_date("2024-06-01", "2024-09-01") |>
  gee_collection_filter_bounds(c(-3.9, 40.3, -3.5, 40.6)) |>
  gee_image_collection_median()
nir <- gee_image_select(s2, "B8")
red <- gee_image_select(s2, "B4")
ndvi <- (nir - red) / (nir + red)
vegetation <- ndvi > 0.4 & ndvi <= 1

gee_get_info(sqrt(gee_number(16)) + 1)
} # }
```
