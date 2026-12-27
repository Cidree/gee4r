# gee4r (development version)

## NEW FEATURES

* `gee_as_terra()` accepts an `ImageCollection` and returns one layer per image and band, with the image dates in `terra::time()`.

* `gee_export_image_to_drive()`, `gee_export_image_to_gcs()` and `gee_export_image_to_asset()` accept an `ImageCollection` and start one task per image.

* `gee_map_collection()` maps the images of a collection as layers named by date, with a control to show them one at a time.

* `gee_map()` and `gee_add_layer()` gain a `legend` argument that adds a legend built from the palette and range, or the classes, in `vis`.

* `vis = list(stretch = "percentile")` computes `min` and `max` from the pixels in the area of the map. `gee_add_layer()` and `gee_tile_url()` gain a `region` argument to choose that area.

* `vis = list(stretch = "percentile")` also works in `gee_thumbnail()`, `gee_thumbnail_url()`, `gee_video_thumbnail_url()` and `gee_filmstrip_thumbnail_url()`.

* `vis = list(classes = )` draws images with classes, such as land cover, from a data frame with the value, color and label of each class.

* `gee_add_terrain()` shows a map in 3D, with the elevations of any Earth Engine image.

* `gee_map()` keeps the `pitch` and `bearing` of the map when it zooms to `center`.

* `gee_dataset_vis()` returns the visualization that Google recommends for a dataset of the Earth Engine catalog, with the classes of land cover and similar datasets.

# gee4r 0.1.0

* Initial CRAN release.
