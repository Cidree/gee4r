# Create an Earth Engine feature

Create an Earth Engine feature

## Usage

``` r
gee_feature(x = NULL, properties = NULL)
```

## Arguments

- x:

  A geometry: an Earth Engine `Geometry`, an `sf`/`sfc`/`sfg` object
  (only the first feature of an `sf` object is used, with its attributes
  as properties), a GeoJSON geometry or `NULL` (no geometry). An Earth
  Engine object that is not a geometry is cast to `Feature`.

- properties:

  Optional named list of properties.

## Value

A lazy Earth Engine `Feature`.

## See also

Other constructors:
[`gee_feature_collection()`](https://cidree.github.io/gee4r/reference/gee_feature_collection.md),
[`gee_geometry()`](https://cidree.github.io/gee4r/reference/gee_geometry.md),
[`gee_geometry_constructors`](https://cidree.github.io/gee4r/reference/gee_geometry_constructors.md),
[`gee_image()`](https://cidree.github.io/gee4r/reference/gee_image.md),
[`gee_image_collection()`](https://cidree.github.io/gee4r/reference/gee_image_collection.md),
[`gee_primitives`](https://cidree.github.io/gee4r/reference/gee_primitives.md)

## Examples

``` r
gee_feature(gee_geometry_point(c(-3.7, 40.4)), list(name = "Madrid"))
#> <gee Feature>
#> Feature(geometry = GeometryConstructors.Point(coordinates = [-3.7, 40.4]),
#>   metadata = {name: "Madrid"})
```
