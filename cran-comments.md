## R CMD check results

```
Duration: 50.2s

0 errors ✔ | 0 warnings ✔ | 0 notes ✔
```

* This is a new release.

## Test environments

* local: Ubuntu, R 4.6.2
* GitHub Actions: macOS (release), Windows (release), Ubuntu (devel, release, oldrel-1)
* win-builder: R-devel
* macOS builder: R-release

## Notes for the reviewer

* gee4r is a client for the Google Earth Engine REST API, which needs a
  Google account, a Google Cloud project registered for Earth Engine and
  credentials. Examples that call the API are wrapped in
  `@examplesIf gee_is_initialized()`, so they only run when a session is
  connected. Tests mock all HTTP requests with `httr2::local_mocked_responses()`;
  the live tests in `tests/testthat/test-live.R` are skipped unless
  `GEE4R_TEST_PROJECT` is set.
* About 870 functions are generated from the Earth Engine algorithm list, and
  their documentation reuses the algorithm descriptions written by Google.
* Parts of the code are ports of the Earth Engine Python client
  (Apache License 2.0), so Google LLC is listed as copyright holder; see
  `inst/COPYRIGHTS`.
* Credentials are only written to disk (in `tools::R_user_dir("gee4r", "config")`)
  when the user logs in with `gee_auth(client = ...)`, and can be removed with
  `gee_deauth(clear_cache = TRUE)`. The dataset catalog is cached in
  `tools::R_user_dir("gee4r", "cache")`.
