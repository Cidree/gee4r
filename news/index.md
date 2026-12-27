# Changelog

## gee4r (development version)

### NEW FEATURES

- [`gee_as_terra()`](https://cidree.github.io/gee4r/reference/gee_as_terra.md)
  accepts an `ImageCollection` and returns one layer per image and band,
  with the image dates in
  [`terra::time()`](https://rspatial.github.io/terra/reference/time.html).

- [`gee_export_image_to_drive()`](https://cidree.github.io/gee4r/reference/gee_export_image.md),
  [`gee_export_image_to_gcs()`](https://cidree.github.io/gee4r/reference/gee_export_image.md)
  and
  [`gee_export_image_to_asset()`](https://cidree.github.io/gee4r/reference/gee_export_image.md)
  accept an `ImageCollection` and start one task per image.

- [`gee_map_collection()`](https://cidree.github.io/gee4r/reference/gee_map_collection.md)
  maps the images of a collection as layers named by date, with a
  control to show them one at a time.

- [`gee_map()`](https://cidree.github.io/gee4r/reference/gee_map.md) and
  [`gee_add_layer()`](https://cidree.github.io/gee4r/reference/gee_add_layer.md)
  gain a `legend` argument that adds a legend built from the palette and
  range, or the classes, in `vis`.

- `vis = list(stretch = "percentile")` computes `min` and `max` from the
  pixels in the area of the map.
  [`gee_add_layer()`](https://cidree.github.io/gee4r/reference/gee_add_layer.md)
  and
  [`gee_tile_url()`](https://cidree.github.io/gee4r/reference/gee_tile_url.md)
  gain a `region` argument to choose that area.

- `vis = list(stretch = "percentile")` also works in
  [`gee_thumbnail()`](https://cidree.github.io/gee4r/reference/gee_thumbnail.md),
  [`gee_thumbnail_url()`](https://cidree.github.io/gee4r/reference/gee_thumbnail_url.md),
  [`gee_video_thumbnail_url()`](https://cidree.github.io/gee4r/reference/gee_video_thumbnail_url.md)
  and
  [`gee_filmstrip_thumbnail_url()`](https://cidree.github.io/gee4r/reference/gee_video_thumbnail_url.md).

- `vis = list(classes = )` draws images with classes, such as land
  cover, from a data frame with the value, color and label of each
  class.

- [`gee_add_terrain()`](https://cidree.github.io/gee4r/reference/gee_add_terrain.md)
  shows a map in 3D, with the elevations of any Earth Engine image.

- [`gee_map()`](https://cidree.github.io/gee4r/reference/gee_map.md)
  keeps the `pitch` and `bearing` of the map when it zooms to `center`.

- [`gee_dataset_vis()`](https://cidree.github.io/gee4r/reference/gee_dataset_vis.md)
  returns the visualization that Google recommends for a dataset of the
  Earth Engine catalog, with the classes of land cover and similar
  datasets.

## gee4r 0.1.0

- Initial CRAN release.
