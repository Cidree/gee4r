# Call any Earth Engine algorithm by name

Builds a lazy call to a server-side algorithm. Arguments can be given by
position (in the order of the algorithm's signature) or by name, using
either the API names (`bandSelectors`) or their snake_case version
(`band_selectors`). Arguments are promoted to the types the algorithm
expects (e.g. a string becomes an `Image` when an image is expected).

## Usage

``` r
gee_call(name, ...)
```

## Arguments

- name:

  Algorithm name, e.g. `"Image.select"`.

- ...:

  Arguments of the algorithm.

## Value

A lazy Earth Engine object of the algorithm's return type.

## Details

Algorithms that are not in the signature list shipped with gee4r (e.g.
added to Earth Engine after this version was released) are looked up in
the live list of the current session, so they can be used right away.

## See also

Other low-level:
[`gee`](https://cidree.github.io/gee4r/reference/gee.md),
[`gee_algorithms()`](https://cidree.github.io/gee4r/reference/gee_algorithms.md),
[`gee_serialize()`](https://cidree.github.io/gee4r/reference/gee_serialize.md)

## Examples

``` r
gee_call("Image.select", "USGS/SRTMGL1_003", list("elevation"))
#> <gee Image>
#> Image.select(input = Image.load(id = "USGS/SRTMGL1_003"), bandSelectors =
#>   ["elevation"])
```
