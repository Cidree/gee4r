# OAuth scopes requested by gee4r

OAuth scopes requested by gee4r

## Usage

``` r
gee_scopes()
```

## Value

A character vector with the Earth Engine and Cloud Platform scopes.

## See also

Other authentication:
[`gee_auth()`](https://cidree.github.io/gee4r/reference/gee_auth.md),
[`gee_deauth()`](https://cidree.github.io/gee4r/reference/gee_deauth.md),
[`gee_initialize()`](https://cidree.github.io/gee4r/reference/gee_initialize.md),
[`gee_is_initialized()`](https://cidree.github.io/gee4r/reference/gee_is_initialized.md),
[`gee_session()`](https://cidree.github.io/gee4r/reference/gee_session.md)

## Examples

``` r
gee_scopes()
#> [1] "https://www.googleapis.com/auth/earthengine"   
#> [2] "https://www.googleapis.com/auth/cloud-platform"
```
