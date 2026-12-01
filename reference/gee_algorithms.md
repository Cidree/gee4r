# List available Earth Engine algorithms

Lists the algorithms of the signature snapshot shipped with gee4r, with
the R function that calls each of them.

## Usage

``` r
gee_algorithms(pattern = NULL, hidden = FALSE)
```

## Arguments

- pattern:

  Optional regular expression to filter algorithm names.

- hidden:

  Logical. Include hidden (internal) algorithms?

## Value

A data frame with columns `name`, `returns`, `r_function`, `deprecated`
and `description`.

## See also

Other low-level:
[`gee`](https://cidree.github.io/gee4r/reference/gee.md),
[`gee_call()`](https://cidree.github.io/gee4r/reference/gee_call.md),
[`gee_serialize()`](https://cidree.github.io/gee4r/reference/gee_serialize.md)

## Examples

``` r
gee_algorithms("^Image\\.reduce")
#>                              name              returns
#> 1                    Image.reduce Image<unknown bands>
#> 2 Image.reduceConnectedComponents Image<unknown bands>
#> 3        Image.reduceNeighborhood Image<unknown bands>
#> 4              Image.reduceRegion   Dictionary<Object>
#> 5             Image.reduceRegions    FeatureCollection
#> 6          Image.reduceResolution Image<unknown bands>
#> 7           Image.reduceToVectors    FeatureCollection
#>                              r_function deprecated
#> 1                      gee_image_reduce      FALSE
#> 2 gee_image_reduce_connected_components      FALSE
#> 3         gee_image_reduce_neighborhood      FALSE
#> 4               gee_image_reduce_region      FALSE
#> 5              gee_image_reduce_regions      FALSE
#> 6           gee_image_reduce_resolution      FALSE
#> 7           gee_image_reduce_to_vectors      FALSE
#>                                                                                            description
#> 1                                                    Applies a reducer to all of the bands of an image
#> 2                                       Applies a reducer to all of the pixels inside of each 'object'
#> 3   Applies the given reducer to the neighborhood around each pixel, as determined by the given kernel
#> 4                                               Apply a reducer to all the pixels in a specific region
#> 5                                Apply a reducer over the area of each feature in the given collection
#> 6 Enables reprojection using the given reducer to combine all input pixels corresponding to each ou...
#> 7                             Convert an image to a feature collection by reducing homogeneous regions
```
