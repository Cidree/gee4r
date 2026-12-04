# Authenticate with Google Earth Engine

Finds credentials to access Earth Engine. You usually do not need to
call this function:
[`gee_initialize()`](https://cidree.github.io/gee4r/reference/gee_initialize.md)
calls it. Credentials are searched in this order:

## Usage

``` r
gee_auth(
  credentials = NULL,
  client = NULL,
  scopes = gee_scopes(),
  cache = TRUE,
  quiet = NULL
)
```

## Arguments

- credentials:

  Optional path to a credentials file (service account key or
  `authorized_user` credentials), or the parsed content as a list.

- client:

  Optional path to an OAuth client JSON file (type "Desktop app") to log
  in with the browser.

- scopes:

  OAuth scopes. Defaults to
  [`gee_scopes()`](https://cidree.github.io/gee4r/reference/gee_scopes.md).

- cache:

  Logical. When logging in with `client`, save the credentials for
  future sessions (in `tools::R_user_dir("gee4r", "config")`)?

- quiet:

  Logical. Suppress messages?

## Value

Invisibly, a list describing the credentials (type, source and, for
service accounts, the account e-mail).

## Details

1.  `credentials`, or the file in the `GEE4R_CREDENTIALS` environment
    variable;

2.  the file in `GOOGLE_APPLICATION_CREDENTIALS` (e.g. a service account
    key);

3.  credentials saved by a previous `gee_auth(client = ...)`;

4.  the credentials of the Earth Engine Python client
    (`~/.config/earthengine/credentials`, under your user folder on
    Windows), when they include their OAuth client (created with
    `earthengine authenticate` in `gcloud` or `notebook` mode);

5.  gcloud application default credentials.

The simplest way to get credentials on a computer is the [gcloud
CLI](https://cloud.google.com/sdk/docs/install):

    gcloud auth application-default login --scopes=https://www.googleapis.com/auth/earthengine,https://www.googleapis.com/auth/cloud-platform

Without gcloud, create an OAuth client of type "Desktop app" in your
Google Cloud project, download its JSON file and call
`gee_auth(client = "client_secret.json")`: a browser window opens to log
in, and the credentials are saved for future sessions.

On servers and in CI, use a service account key with
`gee_auth(credentials = "key.json")` or
`GOOGLE_APPLICATION_CREDENTIALS`.

## See also

Other authentication:
[`gee_deauth()`](https://cidree.github.io/gee4r/reference/gee_deauth.md),
[`gee_initialize()`](https://cidree.github.io/gee4r/reference/gee_initialize.md),
[`gee_is_initialized()`](https://cidree.github.io/gee4r/reference/gee_is_initialized.md),
[`gee_scopes()`](https://cidree.github.io/gee4r/reference/gee_scopes.md),
[`gee_session()`](https://cidree.github.io/gee4r/reference/gee_session.md)

## Examples

``` r
if (FALSE) { # interactive()
gee_auth()
}
```
