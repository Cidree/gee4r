# Forget the current credentials

Clears the credentials, token and project of the session.

## Usage

``` r
gee_deauth(clear_cache = FALSE)
```

## Arguments

- clear_cache:

  Logical. Also delete the credentials saved by
  `gee_auth(client = ...)`?

## Value

`NULL`, invisibly.

## See also

Other authentication:
[`gee_auth()`](https://cidree.github.io/gee4r/reference/gee_auth.md),
[`gee_initialize()`](https://cidree.github.io/gee4r/reference/gee_initialize.md),
[`gee_is_initialized()`](https://cidree.github.io/gee4r/reference/gee_is_initialized.md),
[`gee_scopes()`](https://cidree.github.io/gee4r/reference/gee_scopes.md),
[`gee_session()`](https://cidree.github.io/gee4r/reference/gee_session.md)

## Examples

``` r
gee_deauth()
```
