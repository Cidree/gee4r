# CLAUDE.md

## Overview

`gee4r` is a native R client for Google Earth Engine (no Python). It
talks to the EE REST API (`https://earthengine.googleapis.com/v1`) with
httr2, represents EE objects as lazy expression graphs in S7 classes,
and serializes them exactly like the Python client (`earthengine-api`).
Outputs go to terra (rasters), sf/duckspatial (vectors) and mapgl
(maps).

## Commands

``` r

devtools::load_all()
devtools::document()            # never edit man/ or NAMESPACE by hand
devtools::test()                # offline: HTTP is mocked with httr2::local_mocked_responses()
devtools::test(filter = "serialize")
devtools::check(vignettes = FALSE)
```

- Live tests (`tests/testthat/test-live.R`) run only with
  `GEE4R_TEST_PROJECT=<project>` and credentials (e.g. gcloud ADC).
- Regenerate the API after changing the algorithm snapshot or the
  generator: `Rscript data-raw/generate_api.R`, then
  `devtools::document()`.
- Refresh the snapshot from the live API:
  `EARTHENGINE_PROJECT=... Rscript data-raw/fetch_algorithms.R`; check
  drift with `data-raw/check_api_drift.R`.
- Map figures in the vignettes are screenshots (the vignettes are not
  evaluated): regenerate them with `Rscript data-raw/vignette_figures.R`
  (needs credentials and Chrome). They go to `vignettes/figures/`
  (package vignettes, shipped) and `vignettes/articles/images/` (pkgdown
  articles, build-ignored).
- Golden serialization fixtures (`tests/testthat/fixtures/golden.json`)
  come from `data-raw/python_golden.py`, which runs the earthengine-api
  source offline (`data-raw/ee_offline.py` stubs its network deps). Add
  a case there and the matching R expression in `test-serialize.R`.

## Architecture

- `R/gen_*.R` and `R/sysdata.rda` are **generated** by
  `data-raw/generate_api.R` from `data-raw/algorithms.json`. Do not edit
  them by hand; change the generator instead.
- Hand-written functions with the same name as a generated one
  (e.g. [`gee_image_select()`](https://cidree.github.io/gee4r/reference/gee_image_select.md)
  with varargs) are detected by the generator (it scans `R/` for
  `gee_* <- function`) and not generated.
- Core: `classes.R` (S7 classes in the `.gee_cls` registry), `node.R`
  (expression nodes), `serialize.R` (port of `serializer.py`; must keep
  producing the same JSON as Python), `promote.R` (port of
  `ee._Promote`), `function.R` (R closures -\> function definitions,
  `_MAPPING_VAR_<n>_<i>` naming), `invoke.R` (`gee_invoke()`,
  [`gee_call()`](https://cidree.github.io/gee4r/reference/gee_call.md)).
- `dollar.R`: `$` methods on S7 objects, the `gee` namespace, and the
  tables of hand-written methods (`.gee_sugar_methods`,
  `.gee_sugar_statics`, `.gee_constructors`). When adding a client-side
  helper that has a JS/Python method name, register it there.
- S7 methods for base generics (`print`, `format`, `$`) must be defined
  inside `local({ ... })`, otherwise the replacement call creates
  `print`/`$` bindings in the namespace and breaks S3 registration.
- Auth never uses a bundled/borrowed OAuth client: gcloud ADC, EE
  credential files with their own client, service accounts (JWT signed
  with openssl), or the user’s own Desktop OAuth client.
- HTTP: `gee_request()` in `http.R`; downloads in `io_info.R`,
  `io_raster.R` (chunked `computePixels`), `io_vector.R` (paged
  `computeFeatures`); maps in `map.R`.

## Conventions

- Prefix `gee_`; files grouped by family; assertion helpers in
  `utils_assert.R` (rlang style, `cli::cli_abort(..., call = call)`).
- Tests in `tests/testthat/test-<R file stem>.R` with
  `describe()`/`it()`.
- NEWS bullets under the development version, `## NEW FEATURES`.
- After every new feature, rewrite `test_feat.R` (repo root;
  git-excluded via `.git/info/exclude` and build-ignored) with runnable
  examples of that feature, for the user to try it live. Follow the
  existing layout: `devtools::load_all()`,
  `gee_initialize(project = Sys.getenv("EARTHENGINE_PROJECT"))`, shared
  objects at the top, then numbered examples grouped in
  `# -- Section --` blocks covering the main uses, options and `$`
  methods, ending with an `# -- Errors --` block of
  [`try()`](https://rdrr.io/r/base/try.html) calls for the argument
  checks. Run it live before finishing
  (e.g. `EARTHENGINE_PROJECT=rgee-base`, with
  [`browseURL()`](https://rdrr.io/r/utils/browseURL.html) stubbed).
