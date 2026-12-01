# Create an Earth Engine image collection

Create an Earth Engine image collection

## Usage

``` r
gee_image_collection(x)
```

## Arguments

- x:

  One of:

  - a string: the id of an image collection, e.g.
    `"COPERNICUS/S2_SR_HARMONIZED"`;

  - a list of images (or values accepted by
    [`gee_image()`](https://cidree.github.io/gee4r/reference/gee_image.md));

  - a single image;

  - an Earth Engine object: cast to `ImageCollection`.

## Value

A lazy Earth Engine `ImageCollection`.

## See also

Other constructors:
[`gee_feature()`](https://cidree.github.io/gee4r/reference/gee_feature.md),
[`gee_feature_collection()`](https://cidree.github.io/gee4r/reference/gee_feature_collection.md),
[`gee_geometry()`](https://cidree.github.io/gee4r/reference/gee_geometry.md),
[`gee_geometry_constructors`](https://cidree.github.io/gee4r/reference/gee_geometry_constructors.md),
[`gee_image()`](https://cidree.github.io/gee4r/reference/gee_image.md),
[`gee_primitives`](https://cidree.github.io/gee4r/reference/gee_primitives.md)

## Examples

``` r
gee_image_collection("COPERNICUS/S2_SR_HARMONIZED")
#> <gee ImageCollection>
#> ImageCollection.load(id = "COPERNICUS/S2_SR_HARMONIZED")
gee_image_collection(list(gee_image(1), gee_image(2)))
#> <gee ImageCollection>
#> ImageCollection.fromImages(images = [Image.constant(value = 1),
#>   Image.constant(value = 2)])
```
