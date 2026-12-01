# Earth Engine namespace for JavaScript/Python-style code

`gee` gives access to Earth Engine constructors and static methods with
the same names as in the JavaScript and Python clients, which makes it
easy to port existing scripts:

## Usage

``` r
gee
```

## Format

An object of class `gee_namespace`.

## Details

- `gee$Image("USGS/SRTMGL1_003")`, `gee$ImageCollection(...)`,
  `gee$FeatureCollection(...)`, `gee$Geometry$Point(c(x, y))`, ...

- static methods, e.g. `gee$Reducer$mean()`, `gee$Filter$eq("name", 1)`,
  `gee$Image$constant(1)`;

- any algorithm by its full name, e.g. `gee$Algorithms$If(...)`.

Methods of objects are called with `$` as well:
`gee$Image("USGS/SRTMGL1_003")$select("elevation")`.

## See also

Other low-level:
[`gee_algorithms()`](https://cidree.github.io/gee4r/reference/gee_algorithms.md),
[`gee_call()`](https://cidree.github.io/gee4r/reference/gee_call.md),
[`gee_serialize()`](https://cidree.github.io/gee4r/reference/gee_serialize.md)

## Examples

``` r
dem <- gee$Image("USGS/SRTMGL1_003")
slope <- gee$Terrain$slope(dem)
gee$Reducer$mean()
#> <gee Reducer>
#> Reducer.mean()
gee$Filter$eq("country_na", "Spain")
#> <gee Filter>
#> Filter.equals(leftField = "country_na", rightValue = "Spain")
```
