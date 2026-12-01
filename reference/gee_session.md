# Information about the current session

Information about the current session

## Usage

``` r
gee_session()
```

## Value

Invisibly, a list with the project, the credentials type and source, and
whether the session is initialized.

## See also

Other authentication:
[`gee_auth()`](https://cidree.github.io/gee4r/reference/gee_auth.md),
[`gee_deauth()`](https://cidree.github.io/gee4r/reference/gee_deauth.md),
[`gee_initialize()`](https://cidree.github.io/gee4r/reference/gee_initialize.md),
[`gee_is_initialized()`](https://cidree.github.io/gee4r/reference/gee_is_initialized.md),
[`gee_scopes()`](https://cidree.github.io/gee4r/reference/gee_scopes.md)

## Examples

``` r
gee_session()
#> Earth Engine session
#> • Initialized: FALSE
#> • Project: <none>
#> • Credentials: <none>
```
