# Create an Earth Engine geometry

Converts spatial objects to an Earth Engine `Geometry`. Supported
inputs:

## Usage

``` r
gee_geometry(x, proj = NULL, geodesic = NULL, even_odd = NULL)
```

## Arguments

- x:

  Object to convert.

- proj:

  Optional projection (e.g. `"EPSG:3857"`) of the coordinates.

- geodesic:

  Optional logical. Should edges be geodesic (`TRUE`) or straight in the
  projection (`FALSE`)?

- even_odd:

  Optional logical. Interpret polygon interiors with the even/odd rule
  (`TRUE`) or the left-inside rule (`FALSE`)?

## Value

A lazy Earth Engine `Geometry`.

## Details

- `sf`, `sfc` and `sfg` objects (several geometries are combined with
  [`sf::st_combine()`](https://r-spatial.github.io/sf/reference/geos_combine.html));

- `duckspatial_df` objects (collected to sf first);

- bounding boxes:
  [`sf::st_bbox()`](https://r-spatial.github.io/sf/reference/st_bbox.html)
  objects,
  [`terra::SpatExtent`](https://rspatial.github.io/terra/reference/SpatExtent-class.html),
  and numeric vectors `c(xmin, ymin, xmax, ymax)` (longitude/latitude);

- GeoJSON geometries, as an R list or a JSON string;

- Earth Engine objects, which are cast to `Geometry`.

Geometries in longitude/latitude (EPSG:4326) are sent as they are and
use Earth Engine's default geodesic edges. Geometries in other
coordinate reference systems keep their CRS (sent as `crs`) and use
planar edges. Bounding boxes are always planar rectangles.

## See also

Other constructors:
[`gee_feature()`](https://cidree.github.io/gee4r/reference/gee_feature.md),
[`gee_feature_collection()`](https://cidree.github.io/gee4r/reference/gee_feature_collection.md),
[`gee_geometry_constructors`](https://cidree.github.io/gee4r/reference/gee_geometry_constructors.md),
[`gee_image()`](https://cidree.github.io/gee4r/reference/gee_image.md),
[`gee_image_collection()`](https://cidree.github.io/gee4r/reference/gee_image_collection.md),
[`gee_primitives`](https://cidree.github.io/gee4r/reference/gee_primitives.md)

## Examples

``` r
gee_geometry(c(-4, 40, -3, 41))
#> <gee Geometry>
#> GeometryConstructors.Polygon(coordinates = [[[-4, 41], [-4, 40], [-3, 40],
#>   [-3, 41]]], geodesic = false)
gee_geometry(list(type = "Point", coordinates = c(-3.7, 40.4)))
#> <gee Geometry>
#> GeometryConstructors.Point(coordinates = [-3.7, 40.4])
```
