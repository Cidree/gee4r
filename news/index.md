# Changelog

## gee4r 0.1.0

- Initial CRAN release.

### NEW FEATURES

- A native R client for the Google Earth Engine REST API.
- [`gee_initialize()`](https://cidree.github.io/gee4r/reference/gee_initialize.md),
  [`gee_auth()`](https://cidree.github.io/gee4r/reference/gee_auth.md),
  [`gee_deauth()`](https://cidree.github.io/gee4r/reference/gee_deauth.md)
  and
  [`gee_session()`](https://cidree.github.io/gee4r/reference/gee_session.md):
  connect with gcloud application default credentials, Earth Engine
  Python credentials, service account keys or your own OAuth client.
- Lazy Earth Engine objects as S7 classes, serialized exactly as the
  official Python client does
  ([`gee_serialize()`](https://cidree.github.io/gee4r/reference/gee_serialize.md)).
- 873 functions generated from the Earth Engine algorithm list
  (e.g. [`gee_image_normalized_difference()`](https://cidree.github.io/gee4r/reference/gee_image_normalized_difference.md)),
  `$` methods with the JavaScript/Python names, the `gee` namespace
  (`gee$Reducer$mean()`), and
  [`gee_call()`](https://cidree.github.io/gee4r/reference/gee_call.md)
  for any algorithm.
- Constructors:
  [`gee_image()`](https://cidree.github.io/gee4r/reference/gee_image.md),
  [`gee_image_collection()`](https://cidree.github.io/gee4r/reference/gee_image_collection.md),
  [`gee_feature()`](https://cidree.github.io/gee4r/reference/gee_feature.md),
  [`gee_feature_collection()`](https://cidree.github.io/gee4r/reference/gee_feature_collection.md),
  [`gee_geometry()`](https://cidree.github.io/gee4r/reference/gee_geometry.md)
  (from sf, bounding boxes, terra extents, GeoJSON), geometry
  constructors and primitives.
- Client-side helpers:
  [`gee_collection_filter_date()`](https://cidree.github.io/gee4r/reference/gee_collection_filter_date.md),
  [`gee_collection_filter_bounds()`](https://cidree.github.io/gee4r/reference/gee_collection_filter_bounds.md),
  [`gee_collection_map()`](https://cidree.github.io/gee4r/reference/gee_collection_map.md)
  and
  [`gee_collection_iterate()`](https://cidree.github.io/gee4r/reference/gee_collection_iterate.md)
  with R functions, filters
  ([`gee_filter_eq()`](https://cidree.github.io/gee4r/reference/gee_filters.md),
  …),
  [`gee_image_select()`](https://cidree.github.io/gee4r/reference/gee_image_select.md).
- Downloads:
  [`gee_get_info()`](https://cidree.github.io/gee4r/reference/gee_get_info.md),
  [`gee_as_terra()`](https://cidree.github.io/gee4r/reference/gee_as_terra.md)
  (chunked, parallel `computePixels`),
  [`gee_as_sf()`](https://cidree.github.io/gee4r/reference/gee_as_sf.md)
  and
  [`gee_as_duckspatial()`](https://cidree.github.io/gee4r/reference/gee_as_duckspatial.md)
  (paged `computeFeatures`).
- [`gee_search_datasets()`](https://cidree.github.io/gee4r/reference/gee_search_datasets.md)
  searches the Earth Engine and community dataset catalogs by keywords.
- Maps:
  [`gee_map()`](https://cidree.github.io/gee4r/reference/gee_map.md),
  [`gee_add_layer()`](https://cidree.github.io/gee4r/reference/gee_add_layer.md)
  and
  [`gee_tile_url()`](https://cidree.github.io/gee4r/reference/gee_tile_url.md)
  for mapgl.
- [`gee_get_info()`](https://cidree.github.io/gee4r/reference/gee_get_info.md)
  returns lists with class `gee_info`, which print as a tree (like
  geemap), and
  [`gee_view_info()`](https://cidree.github.io/gee4r/reference/gee_view_info.md)
  opens them as a collapsible tree in the Viewer (requires listviewer).
- [`gee_map()`](https://cidree.github.io/gee4r/reference/gee_map.md)
  gains `engine` to create Mapbox maps (`engine = "mapbox"`), and
  [`gee_add_layer()`](https://cidree.github.io/gee4r/reference/gee_add_layer.md)
  gains `fit` to zoom any mapgl map to an Earth Engine layer.
- Images and numbers work with R operators (`+`, `-`, `*`, `/`, `^`,
  `%%`, `%/%`, `==`, `>`, `&`, `|`, `!`, …) and math functions
  ([`sqrt()`](https://rdrr.io/r/base/MathFun.html),
  [`log()`](https://rdrr.io/r/base/Log.html),
  [`abs()`](https://rdrr.io/r/base/MathFun.html),
  [`round()`](https://rdrr.io/r/base/Round.html),
  [`cos()`](https://rdrr.io/r/base/Trig.html), …), so an NDVI can be
  written as `(nir - red) / (nir + red)` (see
  [`?gee_operators`](https://cidree.github.io/gee4r/reference/gee_operators.md)).
- Export tasks:
  [`gee_export_image_to_drive()`](https://cidree.github.io/gee4r/reference/gee_export_image.md),
  [`gee_export_image_to_gcs()`](https://cidree.github.io/gee4r/reference/gee_export_image.md),
  [`gee_export_image_to_asset()`](https://cidree.github.io/gee4r/reference/gee_export_image.md),
  [`gee_export_table_to_drive()`](https://cidree.github.io/gee4r/reference/gee_export_table.md),
  [`gee_export_table_to_gcs()`](https://cidree.github.io/gee4r/reference/gee_export_table.md)
  and
  [`gee_export_table_to_asset()`](https://cidree.github.io/gee4r/reference/gee_export_table.md)
  start batch exports with the same requests as the Python client
  (`Export.image.toDrive()`, …). Follow them with
  [`gee_task_status()`](https://cidree.github.io/gee4r/reference/gee_task.md),
  [`gee_task_list()`](https://cidree.github.io/gee4r/reference/gee_task.md),
  [`gee_task_cancel()`](https://cidree.github.io/gee4r/reference/gee_task.md)
  and
  [`gee_task_wait()`](https://cidree.github.io/gee4r/reference/gee_task.md).
- [`gee_task_download()`](https://cidree.github.io/gee4r/reference/gee_task_download.md)
  downloads the files of a completed export from Google Drive or Cloud
  Storage (all GeoTIFF tiles of large images). Drive needs the Drive
  scope, which `gee_scopes(drive = TRUE)` adds.
- New client-side helpers from the JavaScript and Python clients:
  [`gee_image_expression()`](https://cidree.github.io/gee4r/reference/gee_image_expression.md)
  (`$expression()`) evaluates arithmetic expressions on images,
  [`gee_collection_sort()`](https://cidree.github.io/gee4r/reference/gee_collection_sort.md)
  (`$sort()`) sorts collections by a property, and
  [`gee_feature_collection_select()`](https://cidree.github.io/gee4r/reference/gee_feature_collection_select.md)
  (`$select()` on feature collections) selects and renames feature
  properties.
- Thumbnails, animations and download URLs, with the same requests as
  the Python client:
  [`gee_thumbnail_url()`](https://cidree.github.io/gee4r/reference/gee_thumbnail_url.md)
  (`$getThumbURL()`) renders an image as PNG or JPEG,
  [`gee_thumbnail()`](https://cidree.github.io/gee4r/reference/gee_thumbnail.md)
  downloads and plots it,
  [`gee_video_thumbnail_url()`](https://cidree.github.io/gee4r/reference/gee_video_thumbnail_url.md)
  (`$getVideoThumbURL()`) and
  [`gee_filmstrip_thumbnail_url()`](https://cidree.github.io/gee4r/reference/gee_video_thumbnail_url.md)
  (`$getFilmstripThumbURL()`) turn an image collection into an animated
  GIF or a filmstrip, and
  [`gee_download_url()`](https://cidree.github.io/gee4r/reference/gee_download_url.md)
  (`$getDownloadURL()`) returns a link to download a small image as
  GeoTIFF or NumPy, or a feature collection as CSV, GeoJSON, KML or KMZ.
- Asset management, with the same requests as the Python client:
  [`gee_asset_list()`](https://cidree.github.io/gee4r/reference/gee_asset_list.md)
  lists folders and collections (recursively, with sizes),
  [`gee_asset_info()`](https://cidree.github.io/gee4r/reference/gee_asset_info.md)
  and
  [`gee_asset_exists()`](https://cidree.github.io/gee4r/reference/gee_asset_info.md)
  inspect assets,
  [`gee_asset_create_folder()`](https://cidree.github.io/gee4r/reference/gee_asset_create_folder.md)
  and
  [`gee_asset_create_collection()`](https://cidree.github.io/gee4r/reference/gee_asset_create_folder.md)
  create them (with missing parents),
  [`gee_asset_copy()`](https://cidree.github.io/gee4r/reference/gee_asset_copy.md),
  [`gee_asset_move()`](https://cidree.github.io/gee4r/reference/gee_asset_copy.md)
  and
  [`gee_asset_delete()`](https://cidree.github.io/gee4r/reference/gee_asset_delete.md)
  work on single assets or whole folders,
  [`gee_asset_set_properties()`](https://cidree.github.io/gee4r/reference/gee_asset_set_properties.md)
  sets or deletes properties and dates,
  [`gee_asset_acl()`](https://cidree.github.io/gee4r/reference/gee_asset_acl.md)
  and
  [`gee_asset_set_acl()`](https://cidree.github.io/gee4r/reference/gee_asset_acl.md)
  read and change who can access an asset, and
  [`gee_asset_quota()`](https://cidree.github.io/gee4r/reference/gee_asset_quota.md)
  shows the storage used.
- [`gee_extract()`](https://cidree.github.io/gee4r/reference/gee_extract.md)
  extracts image values for points and polygons (zonal statistics) with
  `Image.reduceRegions`: from an `Image` it returns one row per feature,
  and from an `ImageCollection` a long time series (one row per feature
  and image, with `image_id` and `date`). Local sf features are sent in
  batches and the results are joined back to them, keeping their
  attributes, geometry and CRS. `fun` takes a reducer name (`"mean"`,
  `"median"`, …), a `Reducer`, or several of them
  (`fun = c("min", "mean", "max")`), combined into one reducer so that
  all statistics come from a single pass.

### BUG FIXES

- [`gee_feature_collection()`](https://cidree.github.io/gee4r/reference/gee_feature_collection.md)
  and
  [`gee_geometry()`](https://cidree.github.io/gee4r/reference/gee_geometry.md)
  work with points in a projected CRS. Before, `geodesic` was sent to
  `GeometryConstructors.Point`, which does not accept it, and the
  conversion failed.
- [`gee_image_clip()`](https://cidree.github.io/gee4r/reference/gee_image_clip.md)
  (and `$clip()`) converts its `geometry` with
  [`gee_geometry()`](https://cidree.github.io/gee4r/reference/gee_geometry.md),
  as the Python client does, so bounding boxes and sf objects work.
  Before, they were sent as plain lists and Earth Engine rejected them.
- Security hardening: the credentials cache written by
  `gee_auth(client = ...)` is created readable only by its owner (and
  its folder too); credentials and OAuth client files whose `token_uri`
  is not https are rejected; the `gee4r.base_url`, `gee4r.drive_url` and
  `gee4r.storage_url` options must be https URLs, since requests send
  the access token to them;
  [`gee_asset_set_acl()`](https://cidree.github.io/gee4r/reference/gee_asset_acl.md)
  keeps the IAM bindings of roles other than owner, editor and viewer.
  The documentation of
  [`gee_tile_url()`](https://cidree.github.io/gee4r/reference/gee_tile_url.md),
  [`gee_thumbnail_url()`](https://cidree.github.io/gee4r/reference/gee_thumbnail_url.md)
  and
  [`gee_download_url()`](https://cidree.github.io/gee4r/reference/gee_download_url.md)
  now warns that their URLs work without credentials.

### OTHER ENHANCEMENTS

- Requests to Earth Engine are retried on HTTP 502 and 504 errors (as
  well as 429 and 503).
- New article on making maps
  (<https://cidree.github.io/gee4r/articles/maps.html>).
- New vignette
  [`vignette("rgee-comparison")`](https://cidree.github.io/gee4r/articles/rgee-comparison.md)
  comparing gee4r with rgee, with a table to translate rgee code.
- [`vignette("gee4r")`](https://cidree.github.io/gee4r/articles/gee4r.md)
  (Get started) rewritten: what the package is for, how to set up a
  Google Cloud project and credentials, and first steps.
- New articles “Introduction to gee4r”
  (<https://cidree.github.io/gee4r/articles/introduction.html>), on how
  the package works, the pipe and `$` styles, collections, band math,
  server-side functions and reducers, and “Getting results out of Earth
  Engine”
  (<https://cidree.github.io/gee4r/articles/getting-results.html>), on
  values, rasters, vector data, map tiles, export tasks and downloads.
