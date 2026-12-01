# Is the session connected to Earth Engine?

Is the session connected to Earth Engine?

## Usage

``` r
gee_is_initialized()
```

## Value

`TRUE` after a successful
[`gee_initialize()`](https://cidree.github.io/gee4r/reference/gee_initialize.md).

## See also

Other authentication:
[`gee_auth()`](https://cidree.github.io/gee4r/reference/gee_auth.md),
[`gee_deauth()`](https://cidree.github.io/gee4r/reference/gee_deauth.md),
[`gee_initialize()`](https://cidree.github.io/gee4r/reference/gee_initialize.md),
[`gee_scopes()`](https://cidree.github.io/gee4r/reference/gee_scopes.md),
[`gee_session()`](https://cidree.github.io/gee4r/reference/gee_session.md)

## Examples

``` r
gee_is_initialized()
#> [1] FALSE
```
