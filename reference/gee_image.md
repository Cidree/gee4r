# Create an Earth Engine image

Create an Earth Engine image

## Usage

``` r
gee_image(x = NULL, version = NULL)
```

## Arguments

- x:

  One of:

  - a string: the id of an image asset, e.g. `"USGS/SRTMGL1_003"`;

  - a number: a constant image;

  - a vector or list: one band per element, combined into one image;

  - an Earth Engine object: cast to `Image` (an `Array` becomes a
    constant array image);

  - `NULL`: an empty, fully transparent image.

- version:

  Optional asset version (only with an asset id).

## Value

A lazy Earth Engine `Image`.

## See also

Other constructors:
[`gee_feature()`](https://cidree.github.io/gee4r/reference/gee_feature.md),
[`gee_feature_collection()`](https://cidree.github.io/gee4r/reference/gee_feature_collection.md),
[`gee_geometry()`](https://cidree.github.io/gee4r/reference/gee_geometry.md),
[`gee_geometry_constructors`](https://cidree.github.io/gee4r/reference/gee_geometry_constructors.md),
[`gee_image_collection()`](https://cidree.github.io/gee4r/reference/gee_image_collection.md),
[`gee_primitives`](https://cidree.github.io/gee4r/reference/gee_primitives.md)

## Examples

``` r
dem <- gee_image("USGS/SRTMGL1_003")
dem
#> <gee Image>
#> Image.load(id = "USGS/SRTMGL1_003")
gee_image(1)
#> <gee Image>
#> Image.constant(value = 1)
```
