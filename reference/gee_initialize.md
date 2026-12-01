# Connect to Google Earth Engine

Finds credentials (see
[`gee_auth()`](https://cidree.github.io/gee4r/reference/gee_auth.md)),
sets the Google Cloud project used for all requests and checks the
connection with a small computation. Since November 2024, Earth Engine
requires a Cloud project registered for Earth Engine (for commercial or
noncommercial use) with the Earth Engine API enabled.

## Usage

``` r
gee_initialize(project = NULL, credentials = NULL, quiet = NULL)
```

## Arguments

- project:

  Google Cloud project id.

- credentials:

  Optional credentials passed to
  [`gee_auth()`](https://cidree.github.io/gee4r/reference/gee_auth.md).
  When `NULL`, the credentials of the session are used, or searched for.

- quiet:

  Logical. Suppress messages?

## Value

`TRUE`, invisibly.

## Details

The project is taken from, in order: `project`, the option
`gee4r.project`, the environment variables `EARTHENGINE_PROJECT` and
`GOOGLE_CLOUD_PROJECT`, and the quota project of the credentials.

## See also

Other authentication:
[`gee_auth()`](https://cidree.github.io/gee4r/reference/gee_auth.md),
[`gee_deauth()`](https://cidree.github.io/gee4r/reference/gee_deauth.md),
[`gee_is_initialized()`](https://cidree.github.io/gee4r/reference/gee_is_initialized.md),
[`gee_scopes()`](https://cidree.github.io/gee4r/reference/gee_scopes.md),
[`gee_session()`](https://cidree.github.io/gee4r/reference/gee_session.md)

## Examples

``` r
if (FALSE) { # interactive()
gee_initialize(project = "my-project")
}
```
