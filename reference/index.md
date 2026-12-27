# Package index

## Setup and connection

- [`gee_initialize()`](https://cidree.github.io/gee4r/reference/gee_initialize.md)
  : Connect to Google Earth Engine
- [`gee_auth()`](https://cidree.github.io/gee4r/reference/gee_auth.md) :
  Authenticate with Google Earth Engine
- [`gee_deauth()`](https://cidree.github.io/gee4r/reference/gee_deauth.md)
  : Forget the current credentials
- [`gee_session()`](https://cidree.github.io/gee4r/reference/gee_session.md)
  : Information about the current session
- [`gee_is_initialized()`](https://cidree.github.io/gee4r/reference/gee_is_initialized.md)
  : Is the session connected to Earth Engine?
- [`gee_scopes()`](https://cidree.github.io/gee4r/reference/gee_scopes.md)
  : OAuth scopes requested by gee4r

## Dataset catalog

- [`gee_search_datasets()`](https://cidree.github.io/gee4r/reference/gee_search_datasets.md)
  : Search the Earth Engine dataset catalog
- [`gee_dataset_vis()`](https://cidree.github.io/gee4r/reference/gee_dataset_vis.md)
  : Recommended visualization of a dataset

## Constructors

Create Earth Engine objects from asset ids, values and spatial data.

- [`gee_image()`](https://cidree.github.io/gee4r/reference/gee_image.md)
  : Create an Earth Engine image
- [`gee_image_collection()`](https://cidree.github.io/gee4r/reference/gee_image_collection.md)
  : Create an Earth Engine image collection
- [`gee_feature()`](https://cidree.github.io/gee4r/reference/gee_feature.md)
  : Create an Earth Engine feature
- [`gee_feature_collection()`](https://cidree.github.io/gee4r/reference/gee_feature_collection.md)
  : Create an Earth Engine feature collection
- [`gee_geometry()`](https://cidree.github.io/gee4r/reference/gee_geometry.md)
  : Create an Earth Engine geometry
- [`gee_geometry_point()`](https://cidree.github.io/gee4r/reference/gee_geometry_constructors.md)
  [`gee_geometry_multi_point()`](https://cidree.github.io/gee4r/reference/gee_geometry_constructors.md)
  [`gee_geometry_line_string()`](https://cidree.github.io/gee4r/reference/gee_geometry_constructors.md)
  [`gee_geometry_linear_ring()`](https://cidree.github.io/gee4r/reference/gee_geometry_constructors.md)
  [`gee_geometry_multi_line_string()`](https://cidree.github.io/gee4r/reference/gee_geometry_constructors.md)
  [`gee_geometry_polygon()`](https://cidree.github.io/gee4r/reference/gee_geometry_constructors.md)
  [`gee_geometry_multi_polygon()`](https://cidree.github.io/gee4r/reference/gee_geometry_constructors.md)
  [`gee_geometry_rectangle()`](https://cidree.github.io/gee4r/reference/gee_geometry_constructors.md)
  [`gee_geometry_bbox()`](https://cidree.github.io/gee4r/reference/gee_geometry_constructors.md)
  : Constructors for Earth Engine geometries
- [`gee_number()`](https://cidree.github.io/gee4r/reference/gee_primitives.md)
  [`gee_string()`](https://cidree.github.io/gee4r/reference/gee_primitives.md)
  [`gee_list()`](https://cidree.github.io/gee4r/reference/gee_primitives.md)
  [`gee_dictionary()`](https://cidree.github.io/gee4r/reference/gee_primitives.md)
  [`gee_date()`](https://cidree.github.io/gee4r/reference/gee_primitives.md)
  : Create Earth Engine primitive values

## Download

- [`gee_get_info()`](https://cidree.github.io/gee4r/reference/gee_get_info.md)
  : Compute an Earth Engine object and return its value

- [`gee_view_info()`](https://cidree.github.io/gee4r/reference/gee_view_info.md)
  :

  View the result of
  [`gee_get_info()`](https://cidree.github.io/gee4r/reference/gee_get_info.md)
  interactively

- [`gee_as_terra()`](https://cidree.github.io/gee4r/reference/gee_as_terra.md)
  : Download an image as a terra raster

- [`gee_as_sf()`](https://cidree.github.io/gee4r/reference/gee_as_sf.md)
  : Download features as an sf object

- [`gee_as_duckspatial()`](https://cidree.github.io/gee4r/reference/gee_as_duckspatial.md)
  : Download features as a duckspatial lazy table

- [`gee_extract()`](https://cidree.github.io/gee4r/reference/gee_extract.md)
  : Extract image values for points and polygons

## Export tasks

Batch exports to Google Drive, Cloud Storage or assets, for outputs too
large to download.

- [`gee_export_image_to_drive()`](https://cidree.github.io/gee4r/reference/gee_export_image.md)
  [`gee_export_image_to_gcs()`](https://cidree.github.io/gee4r/reference/gee_export_image.md)
  [`gee_export_image_to_asset()`](https://cidree.github.io/gee4r/reference/gee_export_image.md)
  : Export an image to Google Drive, Cloud Storage or an Earth Engine
  asset
- [`gee_export_table_to_drive()`](https://cidree.github.io/gee4r/reference/gee_export_table.md)
  [`gee_export_table_to_gcs()`](https://cidree.github.io/gee4r/reference/gee_export_table.md)
  [`gee_export_table_to_asset()`](https://cidree.github.io/gee4r/reference/gee_export_table.md)
  : Export a table to Google Drive, Cloud Storage or an Earth Engine
  asset
- [`gee_task_status()`](https://cidree.github.io/gee4r/reference/gee_task.md)
  [`gee_task_list()`](https://cidree.github.io/gee4r/reference/gee_task.md)
  [`gee_task_cancel()`](https://cidree.github.io/gee4r/reference/gee_task.md)
  [`gee_task_wait()`](https://cidree.github.io/gee4r/reference/gee_task.md)
  : Follow, list and cancel export tasks
- [`gee_task_download()`](https://cidree.github.io/gee4r/reference/gee_task_download.md)
  : Download the files of an export task

## Assets

List, organize, share and delete the assets of your project.

- [`gee_asset_list()`](https://cidree.github.io/gee4r/reference/gee_asset_list.md)
  : List Earth Engine assets
- [`gee_asset_info()`](https://cidree.github.io/gee4r/reference/gee_asset_info.md)
  [`gee_asset_exists()`](https://cidree.github.io/gee4r/reference/gee_asset_info.md)
  : Metadata of an Earth Engine asset
- [`gee_asset_create_folder()`](https://cidree.github.io/gee4r/reference/gee_asset_create_folder.md)
  [`gee_asset_create_collection()`](https://cidree.github.io/gee4r/reference/gee_asset_create_folder.md)
  : Create asset folders and image collections
- [`gee_asset_copy()`](https://cidree.github.io/gee4r/reference/gee_asset_copy.md)
  [`gee_asset_move()`](https://cidree.github.io/gee4r/reference/gee_asset_copy.md)
  : Copy, move and rename Earth Engine assets
- [`gee_asset_set_properties()`](https://cidree.github.io/gee4r/reference/gee_asset_set_properties.md)
  : Set the properties and dates of an Earth Engine asset
- [`gee_asset_acl()`](https://cidree.github.io/gee4r/reference/gee_asset_acl.md)
  [`gee_asset_set_acl()`](https://cidree.github.io/gee4r/reference/gee_asset_acl.md)
  : Who can read and write an Earth Engine asset
- [`gee_asset_delete()`](https://cidree.github.io/gee4r/reference/gee_asset_delete.md)
  : Delete Earth Engine assets
- [`gee_asset_quota()`](https://cidree.github.io/gee4r/reference/gee_asset_quota.md)
  : Asset quota of the current project

## Mapping

- [`gee_map()`](https://cidree.github.io/gee4r/reference/gee_map.md) :
  Map Earth Engine objects with mapgl
- [`gee_map_collection()`](https://cidree.github.io/gee4r/reference/gee_map_collection.md)
  : Map the images of a collection one at a time
- [`gee_add_layer()`](https://cidree.github.io/gee4r/reference/gee_add_layer.md)
  : Add an Earth Engine layer to a mapgl map
- [`gee_add_terrain()`](https://cidree.github.io/gee4r/reference/gee_add_terrain.md)
  : Add 3D terrain from an Earth Engine elevation model
- [`gee_tile_url()`](https://cidree.github.io/gee4r/reference/gee_tile_url.md)
  : Tile URL of an Earth Engine object

## Thumbnails and download URLs

Static images, animated GIFs and download links rendered by Earth
Engine.

- [`gee_thumbnail()`](https://cidree.github.io/gee4r/reference/gee_thumbnail.md)
  : Download and plot a thumbnail
- [`gee_thumbnail_url()`](https://cidree.github.io/gee4r/reference/gee_thumbnail_url.md)
  : Thumbnail URL of an image
- [`gee_video_thumbnail_url()`](https://cidree.github.io/gee4r/reference/gee_video_thumbnail_url.md)
  [`gee_filmstrip_thumbnail_url()`](https://cidree.github.io/gee4r/reference/gee_video_thumbnail_url.md)
  : Animated GIF and filmstrip of an image collection
- [`gee_download_url()`](https://cidree.github.io/gee4r/reference/gee_download_url.md)
  : Download URL of an image or a feature collection

## Collection, image and filter helpers

Client-side helpers that are not part of the Earth Engine algorithm
list.

- [`gee_collection_filter_date()`](https://cidree.github.io/gee4r/reference/gee_collection_filter_date.md)
  : Filter a collection by date
- [`gee_collection_filter_bounds()`](https://cidree.github.io/gee4r/reference/gee_collection_filter_bounds.md)
  : Filter a collection by location
- [`gee_collection_map()`](https://cidree.github.io/gee4r/reference/gee_collection_map.md)
  : Apply a function to each element of a collection
- [`gee_collection_iterate()`](https://cidree.github.io/gee4r/reference/gee_collection_iterate.md)
  : Iterate a function over a collection
- [`gee_collection_first()`](https://cidree.github.io/gee4r/reference/gee_collection_first.md)
  : First element of a collection
- [`gee_collection_sort()`](https://cidree.github.io/gee4r/reference/gee_collection_sort.md)
  : Sort a collection by a property
- [`gee_feature_collection_select()`](https://cidree.github.io/gee4r/reference/gee_feature_collection_select.md)
  : Select properties of the features of a collection
- [`gee_image_collection_select()`](https://cidree.github.io/gee4r/reference/gee_image_collection_select.md)
  : Select bands of the images of a collection
- [`gee_image_select()`](https://cidree.github.io/gee4r/reference/gee_image_select.md)
  : Select bands of an image
- [`gee_image_rename()`](https://cidree.github.io/gee4r/reference/gee_image_rename.md)
  : Rename the bands of an image
- [`gee_image_clip()`](https://cidree.github.io/gee4r/reference/gee_image_clip.md)
  : Clip an image to a geometry
- [`gee_image_expression()`](https://cidree.github.io/gee4r/reference/gee_image_expression.md)
  : Evaluate an arithmetic expression on images
- [`gee_operators`](https://cidree.github.io/gee4r/reference/gee_operators.md)
  : Operators and math functions on Earth Engine objects
- [`gee_filter_eq()`](https://cidree.github.io/gee4r/reference/gee_filters.md)
  [`gee_filter_neq()`](https://cidree.github.io/gee4r/reference/gee_filters.md)
  [`gee_filter_lt()`](https://cidree.github.io/gee4r/reference/gee_filters.md)
  [`gee_filter_lte()`](https://cidree.github.io/gee4r/reference/gee_filters.md)
  [`gee_filter_gt()`](https://cidree.github.io/gee4r/reference/gee_filters.md)
  [`gee_filter_gte()`](https://cidree.github.io/gee4r/reference/gee_filters.md)
  [`gee_filter_in_list()`](https://cidree.github.io/gee4r/reference/gee_filters.md)
  : Build filters on properties
- [`gee_filter_date()`](https://cidree.github.io/gee4r/reference/gee_filter_date.md)
  : Filter by date
- [`gee_filter_bounds()`](https://cidree.github.io/gee4r/reference/gee_filter_bounds.md)
  : Filter by location
- [`gee_filter_and()`](https://cidree.github.io/gee4r/reference/gee_filter_and.md)
  [`gee_filter_or()`](https://cidree.github.io/gee4r/reference/gee_filter_and.md)
  : Combine filters

## Low-level

- [`gee`](https://cidree.github.io/gee4r/reference/gee.md) : Earth
  Engine namespace for JavaScript/Python-style code
- [`gee_call()`](https://cidree.github.io/gee4r/reference/gee_call.md) :
  Call any Earth Engine algorithm by name
- [`gee_algorithms()`](https://cidree.github.io/gee4r/reference/gee_algorithms.md)
  : List available Earth Engine algorithms
- [`gee_serialize()`](https://cidree.github.io/gee4r/reference/gee_serialize.md)
  : Serialize an Earth Engine object
- [`is_gee()`](https://cidree.github.io/gee4r/reference/is_gee.md) :
  Test whether an object is an Earth Engine object

## Image algorithms

- [`gee_image_abs()`](https://cidree.github.io/gee4r/reference/gee_image_abs.md)
  : Computes the absolute value of the input
- [`gee_image_acos()`](https://cidree.github.io/gee4r/reference/gee_image_acos.md)
  : Computes the arccosine in radians of the input
- [`gee_image_add()`](https://cidree.github.io/gee4r/reference/gee_image_add.md)
  : Adds the first value to the second for each matched pair of bands in
  image1 and image2
- [`gee_image_add_bands()`](https://cidree.github.io/gee4r/reference/gee_image_add_bands.md)
  : Returns an image containing all bands copied from the first input
  and selected bands from the sec...
- [`gee_image_and()`](https://cidree.github.io/gee4r/reference/gee_image_and.md)
  : Returns 1 if and only if both values are non-zero for each matched
  pair of bands in image1 and im...
- [`gee_image_array_accum()`](https://cidree.github.io/gee4r/reference/gee_image_array_accum.md)
  : Accumulates elements of each array pixel along the given axis, by
  setting each element of the res...
- [`gee_image_array_argmax()`](https://cidree.github.io/gee4r/reference/gee_image_array_argmax.md)
  : Computes the positional indices of the maximum value in image of
  array values
- [`gee_image_array_cat()`](https://cidree.github.io/gee4r/reference/gee_image_array_cat.md)
  : Creates an array image by concatenating each array pixel along the
  given axis in each band
- [`gee_image_array_dimensions()`](https://cidree.github.io/gee4r/reference/gee_image_array_dimensions.md)
  : Returns the number of dimensions in each array band, and 0 for
  scalar image bands
- [`gee_image_array_dot_product()`](https://cidree.github.io/gee4r/reference/gee_image_array_dot_product.md)
  : Computes the dot product of each pair of 1-D arrays in the bands of
  the input images
- [`gee_image_array_flatten()`](https://cidree.github.io/gee4r/reference/gee_image_array_flatten.md)
  : Converts a single-band image of equal-shape multidimensional pixels
  to an image of scalar pixels,...
- [`gee_image_array_get()`](https://cidree.github.io/gee4r/reference/gee_image_array_get.md)
  : For each band, an output band of the same name is created with the
  value at the given position ex...
- [`gee_image_array_length()`](https://cidree.github.io/gee4r/reference/gee_image_array_length.md)
  : Returns the length of each pixel's array along the given axis
- [`gee_image_array_lengths()`](https://cidree.github.io/gee4r/reference/gee_image_array_lengths.md)
  : Returns a 1D array image with the length of each array axis
- [`gee_image_array_mask()`](https://cidree.github.io/gee4r/reference/gee_image_array_mask.md)
  : Creates an array image where each array-valued pixel is masked with
  another array-valued pixel, r...
- [`gee_image_array_pad()`](https://cidree.github.io/gee4r/reference/gee_image_array_pad.md)
  : Pads the array values in each pixel to be a fixed length
- [`gee_image_array_project()`](https://cidree.github.io/gee4r/reference/gee_image_array_project.md)
  : Projects the array in each pixel to a lower dimensional space by
  specifying the axes to retain
- [`gee_image_array_reduce()`](https://cidree.github.io/gee4r/reference/gee_image_array_reduce.md)
  : Reduces elements of each array pixel
- [`gee_image_array_repeat()`](https://cidree.github.io/gee4r/reference/gee_image_array_repeat.md)
  : Repeats each array pixel along the given axis
- [`gee_image_array_reshape()`](https://cidree.github.io/gee4r/reference/gee_image_array_reshape.md)
  : Converts array bands of an image with equally-shaped, possibly
  multidimensional pixels to an imag...
- [`gee_image_array_slice()`](https://cidree.github.io/gee4r/reference/gee_image_array_slice.md)
  : Creates a subarray by slicing out each position along the given axis
  from the 'start' (inclusive)...
- [`gee_image_array_sort()`](https://cidree.github.io/gee4r/reference/gee_image_array_sort.md)
  : Sorts elements of each array pixel along one axis
- [`gee_image_array_transpose()`](https://cidree.github.io/gee4r/reference/gee_image_array_transpose.md)
  : Transposes two dimensions of each array pixel
- [`gee_image_asin()`](https://cidree.github.io/gee4r/reference/gee_image_asin.md)
  : Computes the arcsine in radians of the input
- [`gee_image_atan()`](https://cidree.github.io/gee4r/reference/gee_image_atan.md)
  : Computes the arctangent in radians of the input
- [`gee_image_atan2()`](https://cidree.github.io/gee4r/reference/gee_image_atan2.md)
  : Calculates the angle formed by the 2D vector \[x, y\] for each
  matched pair of bands in image1 and ...
- [`gee_image_band_names()`](https://cidree.github.io/gee4r/reference/gee_image_band_names.md)
  : Returns a list containing the names of the bands of an image
- [`gee_image_band_types()`](https://cidree.github.io/gee4r/reference/gee_image_band_types.md)
  : Returns a dictionary of the image's band types
- [`gee_image_bit_count()`](https://cidree.github.io/gee4r/reference/gee_image_bit_count.md)
  : Calculates the number of one-bits in the 64-bit two's complement
  binary representation of the input
- [`gee_image_bits_to_array_image()`](https://cidree.github.io/gee4r/reference/gee_image_bits_to_array_image.md)
  : Turns the bits of an integer into a 1-D array
- [`gee_image_bitwise_and()`](https://cidree.github.io/gee4r/reference/gee_image_bitwise_and.md)
  : Calculates the bitwise AND of the input values for each matched pair
  of bands in image1 and image2
- [`gee_image_bitwise_not()`](https://cidree.github.io/gee4r/reference/gee_image_bitwise_not.md)
  : Calculates the bitwise NOT of the input, in the smallest signed
  integer type that can hold the input
- [`gee_image_bitwise_or()`](https://cidree.github.io/gee4r/reference/gee_image_bitwise_or.md)
  : Calculates the bitwise OR of the input values for each matched pair
  of bands in image1 and image2
- [`gee_image_bitwise_xor()`](https://cidree.github.io/gee4r/reference/gee_image_bitwise_xor.md)
  : Calculates the bitwise XOR of the input values for each matched pair
  of bands in image1 and image2
- [`gee_image_blend()`](https://cidree.github.io/gee4r/reference/gee_image_blend.md)
  : Overlays one image on top of another
- [`gee_image_byte()`](https://cidree.github.io/gee4r/reference/gee_image_byte.md)
  : Casts the input value to an unsigned 8-bit integer
- [`gee_image_cast()`](https://cidree.github.io/gee4r/reference/gee_image_cast.md)
  : Casts some or all bands of an image to the specified types
- [`gee_image_cat()`](https://cidree.github.io/gee4r/reference/gee_image_cat.md)
  : Combines a list of images into a single image which contains all
  bands from all of the images
- [`gee_image_cbrt()`](https://cidree.github.io/gee4r/reference/gee_image_cbrt.md)
  : Computes the cube root of the input
- [`gee_image_ceil()`](https://cidree.github.io/gee4r/reference/gee_image_ceil.md)
  : Computes the smallest integer greater than or equal to the input
- [`gee_image_change_proj()`](https://cidree.github.io/gee4r/reference/gee_image_change_proj.md)
  : Tweaks the projection of the input image, moving each pixel from its
  location in srcProj to the s...
- [`gee_image_clamp()`](https://cidree.github.io/gee4r/reference/gee_image_clamp.md)
  : Clamps the values in all bands of an image to all lie within the
  specified range
- [`gee_image_classify()`](https://cidree.github.io/gee4r/reference/gee_image_classify.md)
  : Classifies an image
- [`gee_image_clip_to_bounds_and_scale()`](https://cidree.github.io/gee4r/reference/gee_image_clip_to_bounds_and_scale.md)
  : Clips an image to the bounds of a Geometry, and scales the clipped
  image to a particular size or ...
- [`gee_image_clip_to_collection()`](https://cidree.github.io/gee4r/reference/gee_image_clip_to_collection.md)
  : Clips an image to a FeatureCollection
- [`gee_image_cluster()`](https://cidree.github.io/gee4r/reference/gee_image_cluster.md)
  : Applies a clusterer to an image
- [`gee_image_connected_components()`](https://cidree.github.io/gee4r/reference/gee_image_connected_components.md)
  : Finds connected components with the same value of the first band of
  the input and labels them wit...
- [`gee_image_connected_pixel_count()`](https://cidree.github.io/gee4r/reference/gee_image_connected_pixel_count.md)
  : Generate an image where each pixel contains the number of 4- or
  8-connected neighbors (including ...
- [`gee_image_constant()`](https://cidree.github.io/gee4r/reference/gee_image_constant.md)
  : Generates an image containing a constant value everywhere
- [`gee_image_convolve()`](https://cidree.github.io/gee4r/reference/gee_image_convolve.md)
  : Convolves each band of an image with the given kernel
- [`gee_image_copy_properties()`](https://cidree.github.io/gee4r/reference/gee_image_copy_properties.md)
  : Copies metadata properties from one element to another
- [`gee_image_cos()`](https://cidree.github.io/gee4r/reference/gee_image_cos.md)
  : Computes the cosine of the input in radians
- [`gee_image_cosh()`](https://cidree.github.io/gee4r/reference/gee_image_cosh.md)
  : Computes the hyperbolic cosine of the input
- [`gee_image_cumulative_cost()`](https://cidree.github.io/gee4r/reference/gee_image_cumulative_cost.md)
  : Computes a cumulative cost map based on an image containing costs to
  traverse each pixel and an i...
- [`gee_image_date()`](https://cidree.github.io/gee4r/reference/gee_image_date.md)
  : Returns the acquisition time of an image as a Date object
- [`gee_image_derivative()`](https://cidree.github.io/gee4r/reference/gee_image_derivative.md)
  : Computes the X and Y discrete derivatives for each band in the input
  image, in pixel coordinates
- [`gee_image_digamma()`](https://cidree.github.io/gee4r/reference/gee_image_digamma.md)
  : Computes the digamma function of the input
- [`gee_image_directional_distance_transform()`](https://cidree.github.io/gee4r/reference/gee_image_directional_distance_transform.md)
  : For each zero-valued pixel in the source, get the distance to the
  nearest non-zero pixels in the ...
- [`gee_image_displace()`](https://cidree.github.io/gee4r/reference/gee_image_displace.md)
  : Warps an image using an image of displacements
- [`gee_image_displacement()`](https://cidree.github.io/gee4r/reference/gee_image_displacement.md)
  : Determines displacements required to register an image to a
  reference image while allowing local,...
- [`gee_image_distance()`](https://cidree.github.io/gee4r/reference/gee_image_distance.md)
  : Computes the distance to the nearest non-zero pixel in each band,
  using the specified distance ke...
- [`gee_image_divide()`](https://cidree.github.io/gee4r/reference/gee_image_divide.md)
  : Divides the first value by the second, returning 0 for division by 0
  for each matched pair of ban...
- [`gee_image_double()`](https://cidree.github.io/gee4r/reference/gee_image_double.md)
  : Casts the input value to a 64-bit float
- [`gee_image_entropy()`](https://cidree.github.io/gee4r/reference/gee_image_entropy.md)
  : Computes the windowed entropy for each band using the specified
  kernel centered on each input pixel
- [`gee_image_eq()`](https://cidree.github.io/gee4r/reference/gee_image_eq.md)
  : Returns 1 if and only if the first value is equal to the second for
  each matched pair of bands in...
- [`gee_image_erf()`](https://cidree.github.io/gee4r/reference/gee_image_erf.md)
  : Computes the error function of the input
- [`gee_image_erf_inv()`](https://cidree.github.io/gee4r/reference/gee_image_erf_inv.md)
  : Computes the inverse error function of the input
- [`gee_image_erfc()`](https://cidree.github.io/gee4r/reference/gee_image_erfc.md)
  : Computes the complementary error function of the input
- [`gee_image_erfc_inv()`](https://cidree.github.io/gee4r/reference/gee_image_erfc_inv.md)
  : Computes the inverse complementary error function of the input
- [`gee_image_exp()`](https://cidree.github.io/gee4r/reference/gee_image_exp.md)
  : Computes the Euler's number e raised to the power of the input
- [`gee_image_fast_distance_transform()`](https://cidree.github.io/gee4r/reference/gee_image_fast_distance_transform.md)
  : Returns the distance, as determined by the specified distance
  metric, to the nearest non-zero val...
- [`gee_image_first()`](https://cidree.github.io/gee4r/reference/gee_image_first.md)
  : Selects the value of the first value for each matched pair of bands
  in image1 and image2
- [`gee_image_first_non_zero()`](https://cidree.github.io/gee4r/reference/gee_image_first_non_zero.md)
  : Selects the first value if it is non-zero, and the second value
  otherwise for each matched pair o...
- [`gee_image_float()`](https://cidree.github.io/gee4r/reference/gee_image_float.md)
  : Casts the input value to a 32-bit float
- [`gee_image_floor()`](https://cidree.github.io/gee4r/reference/gee_image_floor.md)
  : Computes the largest integer less than or equal to the input
- [`gee_image_focal_max()`](https://cidree.github.io/gee4r/reference/gee_image_focal_max.md)
  : Applies a morphological reducer() filter to each band of an image
  using a named or custom kernel
- [`gee_image_focal_mean()`](https://cidree.github.io/gee4r/reference/gee_image_focal_mean.md)
  : Applies a morphological mean filter to each band of an image using a
  named or custom kernel
- [`gee_image_focal_median()`](https://cidree.github.io/gee4r/reference/gee_image_focal_median.md)
  : Applies a morphological reducer() filter to each band of an image
  using a named or custom kernel
- [`gee_image_focal_min()`](https://cidree.github.io/gee4r/reference/gee_image_focal_min.md)
  : Applies a morphological reducer() filter to each band of an image
  using a named or custom kernel
- [`gee_image_focal_mode()`](https://cidree.github.io/gee4r/reference/gee_image_focal_mode.md)
  : Applies a morphological reducer() filter to each band of an image
  using a named or custom kernel
- [`gee_image_gamma()`](https://cidree.github.io/gee4r/reference/gee_image_gamma.md)
  : Computes the gamma function of the input
- [`gee_image_gammainc()`](https://cidree.github.io/gee4r/reference/gee_image_gammainc.md)
  : Calculates the regularized lower incomplete Gamma function
  gamma(x,a) for each matched pair of ba...
- [`gee_image_geometry()`](https://cidree.github.io/gee4r/reference/gee_image_geometry.md)
  : Returns the geometry of a given feature in a given projection
- [`gee_image_glcm_texture()`](https://cidree.github.io/gee4r/reference/gee_image_glcm_texture.md)
  : Computes texture metrics from the Gray Level Co-occurrence Matrix
  around each pixel of every band
- [`gee_image_gradient()`](https://cidree.github.io/gee4r/reference/gee_image_gradient.md)
  : Calculates the x and y gradient
- [`gee_image_gt()`](https://cidree.github.io/gee4r/reference/gee_image_gt.md)
  : Returns 1 if and only if the first value is greater than the second
  for each matched pair of band...
- [`gee_image_gte()`](https://cidree.github.io/gee4r/reference/gee_image_gte.md)
  : Returns 1 if and only if the first value is greater than or equal to
  the second for each matched ...
- [`gee_image_hers_descriptor()`](https://cidree.github.io/gee4r/reference/gee_image_hers_descriptor.md)
  : Creates a dictionary of Histogram Error Ring Statistic (HERS)
  descriptor arrays from square array...
- [`gee_image_hers_feature()`](https://cidree.github.io/gee4r/reference/gee_image_hers_feature.md)
  : Computes the Histogram Error Ring Statistic (HERS) for each pixel in
  each band matching the keys ...
- [`gee_image_hers_image()`](https://cidree.github.io/gee4r/reference/gee_image_hers_image.md)
  : Computes the Histogram Error Ring Statistic (HERS) for each pair of
  pixels in each band present i...
- [`gee_image_hsv_to_rgb()`](https://cidree.github.io/gee4r/reference/gee_image_hsv_to_rgb.md)
  : Transforms the image from the HSV color space to the RGB color space
- [`gee_image_hypot()`](https://cidree.github.io/gee4r/reference/gee_image_hypot.md)
  : Calculates the magnitude of the 2D vector \[x, y\] for each matched
  pair of bands in image1 and image2
- [`gee_image_id()`](https://cidree.github.io/gee4r/reference/gee_image_id.md)
  : Returns the ID of a given element within a collection
- [`gee_image_int()`](https://cidree.github.io/gee4r/reference/gee_image_int.md)
  : Casts the input value to a signed 32-bit integer
- [`gee_image_int16()`](https://cidree.github.io/gee4r/reference/gee_image_int16.md)
  : Casts the input value to a signed 16-bit integer
- [`gee_image_int32()`](https://cidree.github.io/gee4r/reference/gee_image_int32.md)
  : Casts the input value to a signed 32-bit integer
- [`gee_image_int64()`](https://cidree.github.io/gee4r/reference/gee_image_int64.md)
  : Casts the input value to a signed 64-bit integer
- [`gee_image_int8()`](https://cidree.github.io/gee4r/reference/gee_image_int8.md)
  : Casts the input value to a signed 8-bit integer
- [`gee_image_interpolate()`](https://cidree.github.io/gee4r/reference/gee_image_interpolate.md)
  : Interpolates each point in the first band of the input image into
  the piecewise-linear function s...
- [`gee_image_lanczos()`](https://cidree.github.io/gee4r/reference/gee_image_lanczos.md)
  : Computes the Lanczos approximation of the input
- [`gee_image_left_shift()`](https://cidree.github.io/gee4r/reference/gee_image_left_shift.md)
  : Calculates the left shift of the \`left\` bits for each matched pair
  of bands in image1 and image2
- [`gee_image_link_collection()`](https://cidree.github.io/gee4r/reference/gee_image_link_collection.md)
  : Links the source image to a matching image from an image collection
- [`gee_image_load()`](https://cidree.github.io/gee4r/reference/gee_image_load.md)
  : Returns the image given its ID
- [`gee_image_load_geo_tiff()`](https://cidree.github.io/gee4r/reference/gee_image_load_geo_tiff.md)
  : Loads a GeoTIFF as an Image
- [`gee_image_load_zarr_v2_array()`](https://cidree.github.io/gee4r/reference/gee_image_load_zarr_v2_array.md)
  : Loads a Zarr v2 array as an Image
- [`gee_image_log()`](https://cidree.github.io/gee4r/reference/gee_image_log.md)
  : Computes the natural logarithm of the input
- [`gee_image_log10()`](https://cidree.github.io/gee4r/reference/gee_image_log10.md)
  : Computes the base-10 logarithm of the input
- [`gee_image_long()`](https://cidree.github.io/gee4r/reference/gee_image_long.md)
  : Casts the input value to a signed 64-bit integer
- [`gee_image_lt()`](https://cidree.github.io/gee4r/reference/gee_image_lt.md)
  : Returns 1 if and only if the first value is less than the second for
  each matched pair of bands i...
- [`gee_image_lte()`](https://cidree.github.io/gee4r/reference/gee_image_lte.md)
  : Returns 1 if and only if the first value is less than or equal to
  the second for each matched pai...
- [`gee_image_mask()`](https://cidree.github.io/gee4r/reference/gee_image_mask.md)
  : Gets or sets an image's mask
- [`gee_image_matrix_cholesky_decomposition()`](https://cidree.github.io/gee4r/reference/gee_image_matrix_cholesky_decomposition.md)
  : Calculates the Cholesky decomposition of a matrix
- [`gee_image_matrix_determinant()`](https://cidree.github.io/gee4r/reference/gee_image_matrix_determinant.md)
  : Computes the determinant of the matrix
- [`gee_image_matrix_diagonal()`](https://cidree.github.io/gee4r/reference/gee_image_matrix_diagonal.md)
  : Computes the diagonal of the matrix in a single column
- [`gee_image_matrix_fnorm()`](https://cidree.github.io/gee4r/reference/gee_image_matrix_fnorm.md)
  : Computes the Frobenius norm of the matrix
- [`gee_image_matrix_identity()`](https://cidree.github.io/gee4r/reference/gee_image_matrix_identity.md)
  : Creates an image where each pixel is a 2D identity matrix of the
  given size
- [`gee_image_matrix_inverse()`](https://cidree.github.io/gee4r/reference/gee_image_matrix_inverse.md)
  : Computes the inverse of the matrix
- [`gee_image_matrix_lu_decomposition()`](https://cidree.github.io/gee4r/reference/gee_image_matrix_lu_decomposition.md)
  : Calculates the LU matrix decomposition such that P \* input=L \* U,
  where L is lower triangular (wi...
- [`gee_image_matrix_multiply()`](https://cidree.github.io/gee4r/reference/gee_image_matrix_multiply.md)
  : Returns the matrix multiplication A \* B for each matched pair of
  bands in image1 and image2
- [`gee_image_matrix_pseudo_inverse()`](https://cidree.github.io/gee4r/reference/gee_image_matrix_pseudo_inverse.md)
  : Computes the Moore-Penrose pseudoinverse of the matrix
- [`gee_image_matrix_qr_decomposition()`](https://cidree.github.io/gee4r/reference/gee_image_matrix_qr_decomposition.md)
  : Calculates the QR-decomposition of a matrix into two matrices Q and
  R such that input = QR, where...
- [`gee_image_matrix_singular_value_decomposition()`](https://cidree.github.io/gee4r/reference/gee_image_matrix_singular_value_decomposition.md)
  : Calculates the Singular Value Decomposition of the input matrix into
  U \* S \* V', such that U and ...
- [`gee_image_matrix_solve()`](https://cidree.github.io/gee4r/reference/gee_image_matrix_solve.md)
  : Solves for x in the matrix equation A \* x = B, finding a
  least-squares solution if A is overdeter...
- [`gee_image_matrix_to_diag()`](https://cidree.github.io/gee4r/reference/gee_image_matrix_to_diag.md)
  : Computes a square diagonal matrix from a single column matrix
- [`gee_image_matrix_trace()`](https://cidree.github.io/gee4r/reference/gee_image_matrix_trace.md)
  : Computes the trace of the matrix
- [`gee_image_matrix_transpose()`](https://cidree.github.io/gee4r/reference/gee_image_matrix_transpose.md)
  : Transposes two dimensions of each array pixel
- [`gee_image_max()`](https://cidree.github.io/gee4r/reference/gee_image_max.md)
  : Selects the maximum of the first and second values for each matched
  pair of bands in image1 and i...
- [`gee_image_medial_axis()`](https://cidree.github.io/gee4r/reference/gee_image_medial_axis.md)
  : Computes the discrete medial axis of the zero valued pixels of the
  first band of the input
- [`gee_image_metadata()`](https://cidree.github.io/gee4r/reference/gee_image_metadata.md)
  : Generates a constant image of type double from a metadata property
- [`gee_image_min()`](https://cidree.github.io/gee4r/reference/gee_image_min.md)
  : Selects the minimum of the first and second values for each matched
  pair of bands in image1 and i...
- [`gee_image_mod()`](https://cidree.github.io/gee4r/reference/gee_image_mod.md)
  : Calculates the remainder of the first value divided by the second
  for each matched pair of bands ...
- [`gee_image_multiply()`](https://cidree.github.io/gee4r/reference/gee_image_multiply.md)
  : Multiplies the first value by the second for each matched pair of
  bands in image1 and image2
- [`gee_image_neighborhood_to_array()`](https://cidree.github.io/gee4r/reference/gee_image_neighborhood_to_array.md)
  : Turns the neighborhood of each pixel in a scalar image into a 2D
  array
- [`gee_image_neighborhood_to_bands()`](https://cidree.github.io/gee4r/reference/gee_image_neighborhood_to_bands.md)
  : Turns the neighborhood of a pixel into a set of bands
- [`gee_image_neq()`](https://cidree.github.io/gee4r/reference/gee_image_neq.md)
  : Returns 1 if and only if the first value is not equal to the second
  for each matched pair of band...
- [`gee_image_normalized_difference()`](https://cidree.github.io/gee4r/reference/gee_image_normalized_difference.md)
  : Computes the normalized difference between two bands
- [`gee_image_not()`](https://cidree.github.io/gee4r/reference/gee_image_not.md)
  : Returns 0 if the input is non-zero, and 1 otherwise
- [`gee_image_or()`](https://cidree.github.io/gee4r/reference/gee_image_or.md)
  : Returns 1 if and only if either input value is non-zero for each
  matched pair of bands in image1 ...
- [`gee_image_paint()`](https://cidree.github.io/gee4r/reference/gee_image_paint.md)
  : Paints the geometries of a collection onto an image, using the given
  'color' value to replace eac...
- [`gee_image_pixel_area()`](https://cidree.github.io/gee4r/reference/gee_image_pixel_area.md)
  : Generate an image in which the value of each pixel is the area of
  that pixel in square meters
- [`gee_image_pixel_coordinates()`](https://cidree.github.io/gee4r/reference/gee_image_pixel_coordinates.md)
  : Creates a two-band image containing the x and y coordinates of each
  pixel in the given projection
- [`gee_image_pixel_lon_lat()`](https://cidree.github.io/gee4r/reference/gee_image_pixel_lon_lat.md)
  : Creates an image with two bands named 'longitude' and 'latitude',
  containing the longitude and la...
- [`gee_image_polynomial()`](https://cidree.github.io/gee4r/reference/gee_image_polynomial.md)
  : Compute a polynomial at each pixel using the given coefficients
- [`gee_image_pow()`](https://cidree.github.io/gee4r/reference/gee_image_pow.md)
  : Raises the first value to the power of the second for each matched
  pair of bands in image1 and im...
- [`gee_image_projection()`](https://cidree.github.io/gee4r/reference/gee_image_projection.md)
  : Returns the default projection of an Image
- [`gee_image_random()`](https://cidree.github.io/gee4r/reference/gee_image_random.md)
  : Generates a random number at each pixel location
- [`gee_image_random_visualizer()`](https://cidree.github.io/gee4r/reference/gee_image_random_visualizer.md)
  : Creates a visualization image by assigning a random color to each
  unique value of the pixels of t...
- [`gee_image_reduce()`](https://cidree.github.io/gee4r/reference/gee_image_reduce.md)
  : Applies a reducer to all of the bands of an image
- [`gee_image_reduce_connected_components()`](https://cidree.github.io/gee4r/reference/gee_image_reduce_connected_components.md)
  : Applies a reducer to all of the pixels inside of each 'object'
- [`gee_image_reduce_neighborhood()`](https://cidree.github.io/gee4r/reference/gee_image_reduce_neighborhood.md)
  : Applies the given reducer to the neighborhood around each pixel, as
  determined by the given kernel
- [`gee_image_reduce_region()`](https://cidree.github.io/gee4r/reference/gee_image_reduce_region.md)
  : Apply a reducer to all the pixels in a specific region
- [`gee_image_reduce_regions()`](https://cidree.github.io/gee4r/reference/gee_image_reduce_regions.md)
  : Apply a reducer over the area of each feature in the given
  collection
- [`gee_image_reduce_resolution()`](https://cidree.github.io/gee4r/reference/gee_image_reduce_resolution.md)
  : Enables reprojection using the given reducer to combine all input
  pixels corresponding to each ou...
- [`gee_image_reduce_to_vectors()`](https://cidree.github.io/gee4r/reference/gee_image_reduce_to_vectors.md)
  : Convert an image to a feature collection by reducing homogeneous
  regions
- [`gee_image_regexp_rename()`](https://cidree.github.io/gee4r/reference/gee_image_regexp_rename.md)
  : Renames the bands of an image by applying a regular expression
  replacement to the current band names
- [`gee_image_register()`](https://cidree.github.io/gee4r/reference/gee_image_register.md)
  : Registers an image to a reference image while allowing local, rubber
  sheet deformations
- [`gee_image_remap()`](https://cidree.github.io/gee4r/reference/gee_image_remap.md)
  : Maps from input values to output values, represented by two parallel
  lists
- [`gee_image_reproject()`](https://cidree.github.io/gee4r/reference/gee_image_reproject.md)
  : Force an image to be computed in a given projection and resolution
- [`gee_image_resample()`](https://cidree.github.io/gee4r/reference/gee_image_resample.md)
  : An algorithm that returns an image identical to its argument, but
  which uses bilinear or bicubic ...
- [`gee_image_rgb_to_hsv()`](https://cidree.github.io/gee4r/reference/gee_image_rgb_to_hsv.md)
  : Transforms the image from the RGB color space to the HSV color space
- [`gee_image_right_shift()`](https://cidree.github.io/gee4r/reference/gee_image_right_shift.md)
  : Calculates the signed right shift of the \`left\` value by \`right\`
  bits for each matched pair of ba...
- [`gee_image_round()`](https://cidree.github.io/gee4r/reference/gee_image_round.md)
  : Computes the integer nearest to the input
- [`gee_image_rsed_transform()`](https://cidree.github.io/gee4r/reference/gee_image_rsed_transform.md)
  : Reverse Squared Euclidean Distance (RSED) computes the 2D maximal
  height surface created by placi...
- [`gee_image_sample()`](https://cidree.github.io/gee4r/reference/gee_image_sample.md)
  : Samples the pixels of an image, returning them as a
  FeatureCollection
- [`gee_image_sample_rectangle()`](https://cidree.github.io/gee4r/reference/gee_image_sample_rectangle.md)
  : Extracts a rectangular region of pixels from an image into a ND
  array per band
- [`gee_image_sample_regions()`](https://cidree.github.io/gee4r/reference/gee_image_sample_regions.md)
  : Converts each pixel of an image (at a given scale) that intersects
  one or more regions to a Featu...
- [`gee_image_segmentation_g_means()`](https://cidree.github.io/gee4r/reference/gee_image_segmentation_g_means.md)
  : Performs G-Means clustering on the input image
- [`gee_image_segmentation_k_means()`](https://cidree.github.io/gee4r/reference/gee_image_segmentation_k_means.md)
  : Performs K-Means clustering on the input image
- [`gee_image_segmentation_seed_grid()`](https://cidree.github.io/gee4r/reference/gee_image_segmentation_seed_grid.md)
  : Selects seed pixels for clustering
- [`gee_image_segmentation_snic()`](https://cidree.github.io/gee4r/reference/gee_image_segmentation_snic.md)
  : Superpixel clustering based on SNIC (Simple Non-Iterative
  Clustering)
- [`gee_image_self_mask()`](https://cidree.github.io/gee4r/reference/gee_image_self_mask.md)
  : Updates an image's mask at all positions where the existing mask is
  not zero using the value of t...
- [`gee_image_set_default_projection()`](https://cidree.github.io/gee4r/reference/gee_image_set_default_projection.md)
  : Set a default projection to be applied to this image
- [`gee_image_short()`](https://cidree.github.io/gee4r/reference/gee_image_short.md)
  : Casts the input value to a signed 16-bit integer
- [`gee_image_signum()`](https://cidree.github.io/gee4r/reference/gee_image_signum.md)
  : Computes the signum function (sign) of the input; 0 if the input is
  0, 1 if the input is greater ...
- [`gee_image_sin()`](https://cidree.github.io/gee4r/reference/gee_image_sin.md)
  : Computes the sine of the input in radians
- [`gee_image_sinh()`](https://cidree.github.io/gee4r/reference/gee_image_sinh.md)
  : Computes the hyperbolic sine of the input
- [`gee_image_sld_style()`](https://cidree.github.io/gee4r/reference/gee_image_sld_style.md)
  : Styles a raster input with the provided OGC SLD styling
- [`gee_image_slice()`](https://cidree.github.io/gee4r/reference/gee_image_slice.md)
  : Selects a contiguous group of bands from an image by position
- [`gee_image_spectral_dilation()`](https://cidree.github.io/gee4r/reference/gee_image_spectral_dilation.md)
  : Computes the spectral/spatial dilation of an image by computing the
  spectral distance of each pix...
- [`gee_image_spectral_distance()`](https://cidree.github.io/gee4r/reference/gee_image_spectral_distance.md)
  : Computes the per-pixel spectral distance between two images
- [`gee_image_spectral_erosion()`](https://cidree.github.io/gee4r/reference/gee_image_spectral_erosion.md)
  : Computes the spectral/spatial erosion of an image by computing the
  spectral distance of each pixe...
- [`gee_image_spectral_gradient()`](https://cidree.github.io/gee4r/reference/gee_image_spectral_gradient.md)
  : Computes the spectral gradient over all bands of an image (or the
  first band if the image is Arra...
- [`gee_image_sqrt()`](https://cidree.github.io/gee4r/reference/gee_image_sqrt.md)
  : Computes the square root of the input
- [`gee_image_stratified_sample()`](https://cidree.github.io/gee4r/reference/gee_image_stratified_sample.md)
  : Extracts a stratified random sample of points from an image
- [`gee_image_subtract()`](https://cidree.github.io/gee4r/reference/gee_image_subtract.md)
  : Subtracts the second value from the first for each matched pair of
  bands in image1 and image2
- [`gee_image_tan()`](https://cidree.github.io/gee4r/reference/gee_image_tan.md)
  : Computes the tangent of the input in radians
- [`gee_image_tanh()`](https://cidree.github.io/gee4r/reference/gee_image_tanh.md)
  : Computes the hyperbolic tangent of the input
- [`gee_image_to_array()`](https://cidree.github.io/gee4r/reference/gee_image_to_array.md)
  : Concatenates pixels from each band into a single array per pixel
- [`gee_image_to_byte()`](https://cidree.github.io/gee4r/reference/gee_image_to_byte.md)
  : Casts the input value to an unsigned 8-bit integer
- [`gee_image_to_double()`](https://cidree.github.io/gee4r/reference/gee_image_to_double.md)
  : Casts the input value to a 64-bit float
- [`gee_image_to_float()`](https://cidree.github.io/gee4r/reference/gee_image_to_float.md)
  : Casts the input value to a 32-bit float
- [`gee_image_to_int()`](https://cidree.github.io/gee4r/reference/gee_image_to_int.md)
  : Casts the input value to a signed 32-bit integer
- [`gee_image_to_int16()`](https://cidree.github.io/gee4r/reference/gee_image_to_int16.md)
  : Casts the input value to a signed 16-bit integer
- [`gee_image_to_int32()`](https://cidree.github.io/gee4r/reference/gee_image_to_int32.md)
  : Casts the input value to a signed 32-bit integer
- [`gee_image_to_int64()`](https://cidree.github.io/gee4r/reference/gee_image_to_int64.md)
  : Casts the input value to a signed 64-bit integer
- [`gee_image_to_int8()`](https://cidree.github.io/gee4r/reference/gee_image_to_int8.md)
  : Casts the input value to a signed 8-bit integer
- [`gee_image_to_long()`](https://cidree.github.io/gee4r/reference/gee_image_to_long.md)
  : Casts the input value to a signed 64-bit integer
- [`gee_image_to_short()`](https://cidree.github.io/gee4r/reference/gee_image_to_short.md)
  : Casts the input value to a signed 16-bit integer
- [`gee_image_to_uint16()`](https://cidree.github.io/gee4r/reference/gee_image_to_uint16.md)
  : Casts the input value to an unsigned 16-bit integer
- [`gee_image_to_uint32()`](https://cidree.github.io/gee4r/reference/gee_image_to_uint32.md)
  : Casts the input value to an unsigned 32-bit integer
- [`gee_image_to_uint8()`](https://cidree.github.io/gee4r/reference/gee_image_to_uint8.md)
  : Casts the input value to an unsigned 8-bit integer
- [`gee_image_translate()`](https://cidree.github.io/gee4r/reference/gee_image_translate.md)
  : Translate the input image
- [`gee_image_trigamma()`](https://cidree.github.io/gee4r/reference/gee_image_trigamma.md)
  : Computes the trigamma function of the input
- [`gee_image_uint16()`](https://cidree.github.io/gee4r/reference/gee_image_uint16.md)
  : Casts the input value to an unsigned 16-bit integer
- [`gee_image_uint32()`](https://cidree.github.io/gee4r/reference/gee_image_uint32.md)
  : Casts the input value to an unsigned 32-bit integer
- [`gee_image_uint8()`](https://cidree.github.io/gee4r/reference/gee_image_uint8.md)
  : Casts the input value to an unsigned 8-bit integer
- [`gee_image_unit_scale()`](https://cidree.github.io/gee4r/reference/gee_image_unit_scale.md)
  : Scales the input so that the range of input values \[low, high\]
  becomes \[0, 1\]
- [`gee_image_unmask()`](https://cidree.github.io/gee4r/reference/gee_image_unmask.md)
  : Replaces mask and value of the input image with the mask and value
  of another image at all positi...
- [`gee_image_unmix()`](https://cidree.github.io/gee4r/reference/gee_image_unmix.md)
  : Unmix each pixel with the given endmembers, by computing the
  pseudo-inverse and multiplying it th...
- [`gee_image_update_mask()`](https://cidree.github.io/gee4r/reference/gee_image_update_mask.md)
  : Updates an image's mask at all positions where the existing mask is
  not zero
- [`gee_image_visualize()`](https://cidree.github.io/gee4r/reference/gee_image_visualize.md)
  : Produces an RGB or grayscale visualization of an image
- [`gee_image_where()`](https://cidree.github.io/gee4r/reference/gee_image_where.md)
  : Performs conditional replacement of values
- [`gee_image_zero_crossing()`](https://cidree.github.io/gee4r/reference/gee_image_zero_crossing.md)
  : Finds zero-crossings on each band of an image

## ImageCollection algorithms

- [`gee_image_collection_and()`](https://cidree.github.io/gee4r/reference/gee_image_collection_and.md)
  : Reduces an image collection by setting each pixel to 1 if and only
  if all the non-masked values a...
- [`gee_image_collection_cast()`](https://cidree.github.io/gee4r/reference/gee_image_collection_cast.md)
  : Casts some or all bands of each image in an ImageCollection to the
  specified types
- [`gee_image_collection_combine()`](https://cidree.github.io/gee4r/reference/gee_image_collection_combine.md)
  : Makes a new collection that is a copy of the images in primary,
  adding all the bands from the ima...
- [`gee_image_collection_count()`](https://cidree.github.io/gee4r/reference/gee_image_collection_count.md)
  : Reduces an image collection by calculating the number of images with
  a valid mask at each pixel a...
- [`gee_image_collection_forma_trend()`](https://cidree.github.io/gee4r/reference/gee_image_collection_forma_trend.md)
  : Computes the long and short term trends of a time series or
  optionally, the trends of the ratio o...
- [`gee_image_collection_from_images()`](https://cidree.github.io/gee4r/reference/gee_image_collection_from_images.md)
  : Returns the image collection containing the given images
- [`gee_image_collection_get_region()`](https://cidree.github.io/gee4r/reference/gee_image_collection_get_region.md)
  : Output an array of values for each \[pixel, band, image\] tuple in
  an ImageCollection
- [`gee_image_collection_load()`](https://cidree.github.io/gee4r/reference/gee_image_collection_load.md)
  : Returns the image collection given its ID
- [`gee_image_collection_load_zarr_v2_array()`](https://cidree.github.io/gee4r/reference/gee_image_collection_load_zarr_v2_array.md)
  : Loads a Zarr v2 array with 3 or more dimensions (i.e., 1 or more
  non-spatial dimensions) as an Im...
- [`gee_image_collection_max()`](https://cidree.github.io/gee4r/reference/gee_image_collection_max.md)
  : Reduces an image collection by calculating the maximum value of each
  pixel across the stack of al...
- [`gee_image_collection_mean()`](https://cidree.github.io/gee4r/reference/gee_image_collection_mean.md)
  : Reduces an image collection by calculating the mean of all values at
  each pixel across the stack ...
- [`gee_image_collection_median()`](https://cidree.github.io/gee4r/reference/gee_image_collection_median.md)
  : Reduces an image collection by calculating the median of all values
  at each pixel across the stac...
- [`gee_image_collection_merge()`](https://cidree.github.io/gee4r/reference/gee_image_collection_merge.md)
  : Merges two image collections into one
- [`gee_image_collection_min()`](https://cidree.github.io/gee4r/reference/gee_image_collection_min.md)
  : Reduces an image collection by calculating the minimum value of each
  pixel across the stack of al...
- [`gee_image_collection_mode()`](https://cidree.github.io/gee4r/reference/gee_image_collection_mode.md)
  : Reduces an image collection by calculating the most common value at
  each pixel across the stack o...
- [`gee_image_collection_mosaic()`](https://cidree.github.io/gee4r/reference/gee_image_collection_mosaic.md)
  : Composites all the images in a collection, using the mask
- [`gee_image_collection_or()`](https://cidree.github.io/gee4r/reference/gee_image_collection_or.md)
  : Reduces an image collection by setting each pixel to 1 if and only
  if any of the non-masked value...
- [`gee_image_collection_product()`](https://cidree.github.io/gee4r/reference/gee_image_collection_product.md)
  : Reduces an image collection by calculating the product of all values
  at each pixel across the sta...
- [`gee_image_collection_quality_mosaic()`](https://cidree.github.io/gee4r/reference/gee_image_collection_quality_mosaic.md)
  : Composites all the images in a collection, using a quality band as a
  per-pixel ordering function
- [`gee_image_collection_reduce()`](https://cidree.github.io/gee4r/reference/gee_image_collection_reduce.md)
  : Applies a reducer across all of the images in a collection
- [`gee_image_collection_sum()`](https://cidree.github.io/gee4r/reference/gee_image_collection_sum.md)
  : Reduces an image collection by calculating the sum of all values at
  each pixel across the stack o...
- [`gee_image_collection_to_array()`](https://cidree.github.io/gee4r/reference/gee_image_collection_to_array.md)
  : Converts an image collection into an image of 2D arrays
- [`gee_image_collection_to_array_per_band()`](https://cidree.github.io/gee4r/reference/gee_image_collection_to_array_per_band.md)
  : Concatenates multiple images into a single array image
- [`gee_image_collection_to_bands()`](https://cidree.github.io/gee4r/reference/gee_image_collection_to_bands.md)
  : Converts a collection to a single multi-band image containing all of
  the bands of every image in ...

## Collection algorithms

Algorithms for both image and feature collections.

- [`gee_collection_aggregate_array()`](https://cidree.github.io/gee4r/reference/gee_collection_aggregate_array.md)
  : Aggregates over a given property of the objects in a collection,
  calculating a list of all the va...
- [`gee_collection_aggregate_count()`](https://cidree.github.io/gee4r/reference/gee_collection_aggregate_count.md)
  : Aggregates over a given property of the objects in a collection,
  calculating the number of non-nu...
- [`gee_collection_aggregate_count_distinct()`](https://cidree.github.io/gee4r/reference/gee_collection_aggregate_count_distinct.md)
  : Aggregates over a given property of the objects in a collection,
  calculating the number of distin...
- [`gee_collection_aggregate_first()`](https://cidree.github.io/gee4r/reference/gee_collection_aggregate_first.md)
  : Aggregates over a given property of the objects in a collection,
  calculating the property value o...
- [`gee_collection_aggregate_histogram()`](https://cidree.github.io/gee4r/reference/gee_collection_aggregate_histogram.md)
  : Aggregates over a given property of the objects in a collection,
  calculating a histogram of the s...
- [`gee_collection_aggregate_max()`](https://cidree.github.io/gee4r/reference/gee_collection_aggregate_max.md)
  : Aggregates over a given property of the objects in a collection,
  calculating the maximum of the v...
- [`gee_collection_aggregate_mean()`](https://cidree.github.io/gee4r/reference/gee_collection_aggregate_mean.md)
  : Aggregates over a given property of the objects in a collection,
  calculating the mean of the sele...
- [`gee_collection_aggregate_min()`](https://cidree.github.io/gee4r/reference/gee_collection_aggregate_min.md)
  : Aggregates over a given property of the objects in a collection,
  calculating the minimum of the v...
- [`gee_collection_aggregate_product()`](https://cidree.github.io/gee4r/reference/gee_collection_aggregate_product.md)
  : Aggregates over a given property of the objects in a collection,
  calculating the product of the v...
- [`gee_collection_aggregate_sample_sd()`](https://cidree.github.io/gee4r/reference/gee_collection_aggregate_sample_sd.md)
  : Aggregates over a given property of the objects in a collection,
  calculating the sample std
- [`gee_collection_aggregate_sample_var()`](https://cidree.github.io/gee4r/reference/gee_collection_aggregate_sample_var.md)
  : Aggregates over a given property of the objects in a collection,
  calculating the sample variance ...
- [`gee_collection_aggregate_stats()`](https://cidree.github.io/gee4r/reference/gee_collection_aggregate_stats.md)
  : Aggregates over a given property of the objects in a collection,
  calculating the sum, min, max, m...
- [`gee_collection_aggregate_sum()`](https://cidree.github.io/gee4r/reference/gee_collection_aggregate_sum.md)
  : Aggregates over a given property of the objects in a collection,
  calculating the sum of the value...
- [`gee_collection_aggregate_total_sd()`](https://cidree.github.io/gee4r/reference/gee_collection_aggregate_total_sd.md)
  : Aggregates over a given property of the objects in a collection,
  calculating the total std
- [`gee_collection_aggregate_total_var()`](https://cidree.github.io/gee4r/reference/gee_collection_aggregate_total_var.md)
  : Aggregates over a given property of the objects in a collection,
  calculating the total variance o...
- [`gee_collection_bounds()`](https://cidree.github.io/gee4r/reference/gee_collection_bounds.md)
  : Constructs a bounding box around the geometries in a collection
- [`gee_collection_distance()`](https://cidree.github.io/gee4r/reference/gee_collection_distance.md)
  : Produces a DOUBLE image where each pixel is the distance in meters
  from the pixel center to the n...
- [`gee_collection_distinct()`](https://cidree.github.io/gee4r/reference/gee_collection_distinct.md)
  : Removes duplicates from a collection
- [`gee_collection_draw()`](https://cidree.github.io/gee4r/reference/gee_collection_draw.md)
  : Paints a vector collection for visualization
- [`gee_collection_error_matrix()`](https://cidree.github.io/gee4r/reference/gee_collection_error_matrix.md)
  : Computes a 2D error matrix for a collection by comparing two columns
  of a collection: one contain...
- [`gee_collection_filter()`](https://cidree.github.io/gee4r/reference/gee_collection_filter.md)
  : Applies a filter to a given collection
- [`gee_collection_flatten()`](https://cidree.github.io/gee4r/reference/gee_collection_flatten.md)
  : Flattens collections of collections
- [`gee_collection_geometry()`](https://cidree.github.io/gee4r/reference/gee_collection_geometry.md)
  : Extracts and merges the geometries of a collection
- [`gee_collection_limit()`](https://cidree.github.io/gee4r/reference/gee_collection_limit.md)
  : Applies an ordering and limit to a given collection
- [`gee_collection_load_table()`](https://cidree.github.io/gee4r/reference/gee_collection_load_table.md)
  : Returns a Collection of features from a specified table
- [`gee_collection_merge()`](https://cidree.github.io/gee4r/reference/gee_collection_merge.md)
  : Merges two collections into one
- [`gee_collection_random_column()`](https://cidree.github.io/gee4r/reference/gee_collection_random_column.md)
  : Adds a column of deterministic pseudorandom numbers to a collection
- [`gee_collection_reduce_columns()`](https://cidree.github.io/gee4r/reference/gee_collection_reduce_columns.md)
  : Apply a reducer to each element of a collection, using the given
  selectors to determine the inputs
- [`gee_collection_reduce_to_image()`](https://cidree.github.io/gee4r/reference/gee_collection_reduce_to_image.md)
  : Creates an image from a feature collection by applying a reducer
  over the selected properties of ...
- [`gee_collection_remap()`](https://cidree.github.io/gee4r/reference/gee_collection_remap.md)
  : Remaps the value of a specific property in a collection
- [`gee_collection_size()`](https://cidree.github.io/gee4r/reference/gee_collection_size.md)
  : Returns the number of elements in the collection
- [`gee_collection_style()`](https://cidree.github.io/gee4r/reference/gee_collection_style.md)
  : Draw a vector collection for visualization using a simple style
  language
- [`gee_collection_to_list()`](https://cidree.github.io/gee4r/reference/gee_collection_to_list.md)
  : Returns the elements of a collection as a list
- [`gee_collection_union()`](https://cidree.github.io/gee4r/reference/gee_collection_union.md)
  : Merges all geometries in a given collection into one and returns a
  collection containing a single...

## FeatureCollection algorithms

- [`gee_feature_collection_classify()`](https://cidree.github.io/gee4r/reference/gee_feature_collection_classify.md)
  : Classifies each feature in a collection
- [`gee_feature_collection_cluster()`](https://cidree.github.io/gee4r/reference/gee_feature_collection_cluster.md)
  : Clusters each feature in a collection, adding a new column to each
  feature containing the cluster...
- [`gee_feature_collection_inverse_distance()`](https://cidree.github.io/gee4r/reference/gee_feature_collection_inverse_distance.md)
  : Returns an inverse-distance weighted estimate of the value at each
  pixel
- [`gee_feature_collection_kriging()`](https://cidree.github.io/gee4r/reference/gee_feature_collection_kriging.md)
  : Returns the results of sampling a Kriging estimator at each pixel
- [`gee_feature_collection_load_big_query_table()`](https://cidree.github.io/gee4r/reference/gee_feature_collection_load_big_query_table.md)
  : Reads data from a BigQuery table and presents the results as a
  FeatureCollection
- [`gee_feature_collection_make_array()`](https://cidree.github.io/gee4r/reference/gee_feature_collection_make_array.md)
  : Add a 1-D Array to each feature in a collection by combining a list
  of properties for each featur...
- [`gee_feature_collection_random_points()`](https://cidree.github.io/gee4r/reference/gee_feature_collection_random_points.md)
  : Generates points that are uniformly random in the given geometry
- [`gee_feature_collection_run_big_query()`](https://cidree.github.io/gee4r/reference/gee_feature_collection_run_big_query.md)
  : Runs a BigQuery query, fetches the results and presents them as a
  FeatureCollection

## Feature and Element algorithms

- [`gee_feature_area()`](https://cidree.github.io/gee4r/reference/gee_feature_area.md)
  : Returns the area of the feature's default geometry
- [`gee_feature_bounds()`](https://cidree.github.io/gee4r/reference/gee_feature_bounds.md)
  : Returns a feature containing the bounding box of the geometry of a
  given feature
- [`gee_feature_buffer()`](https://cidree.github.io/gee4r/reference/gee_feature_buffer.md)
  : Returns the input buffered by a given distance
- [`gee_feature_centroid()`](https://cidree.github.io/gee4r/reference/gee_feature_centroid.md)
  : Returns a feature containing the point at the center of the
  highest-dimension components of the g...
- [`gee_feature_closest_point()`](https://cidree.github.io/gee4r/reference/gee_feature_closest_point.md)
  : Returns the point on the right input that is nearest to the left
  input
- [`gee_feature_closest_points()`](https://cidree.github.io/gee4r/reference/gee_feature_closest_points.md)
  : Returns a dictionary containing up to two entries representing a
  point on each input feature's ge...
- [`gee_feature_contained_in()`](https://cidree.github.io/gee4r/reference/gee_feature_contained_in.md)
  : Returns true if and only if the geometry of one feature is contained
  in the geometry of another
- [`gee_feature_contains()`](https://cidree.github.io/gee4r/reference/gee_feature_contains.md)
  : Returns true if and only if the geometry of one feature contains the
  geometry of another
- [`gee_feature_convex_hull()`](https://cidree.github.io/gee4r/reference/gee_feature_convex_hull.md)
  : Returns the feature with the geometry replaced by the convex hull of
  the original geometry
- [`gee_feature_cut_lines()`](https://cidree.github.io/gee4r/reference/gee_feature_cut_lines.md)
  : Converts LineString, MultiLineString, and LinearRing geometries into
  a MultiLineString by cutting...
- [`gee_feature_difference()`](https://cidree.github.io/gee4r/reference/gee_feature_difference.md)
  : Returns a feature with the properties of the 'left' feature, and the
  geometry that results from s...
- [`gee_feature_disjoint()`](https://cidree.github.io/gee4r/reference/gee_feature_disjoint.md)
  : Returns true if and only if the feature geometries are disjoint
- [`gee_feature_dissolve()`](https://cidree.github.io/gee4r/reference/gee_feature_dissolve.md)
  : Returns a feature containing the union of the geometry of a feature
- [`gee_feature_distance()`](https://cidree.github.io/gee4r/reference/gee_feature_distance.md)
  : Returns the minimum distance between the geometries of two features
- [`gee_feature_geometry()`](https://cidree.github.io/gee4r/reference/gee_feature_geometry.md)
  : Returns the geometry of a given feature in a given projection
- [`gee_feature_hers_descriptor()`](https://cidree.github.io/gee4r/reference/gee_feature_hers_descriptor.md)
  : Creates a dictionary of Histogram Error Ring Statistic (HERS)
  descriptor arrays from square array...
- [`gee_feature_id()`](https://cidree.github.io/gee4r/reference/gee_feature_id.md)
  : Returns the ID of a given element within a collection
- [`gee_feature_intersection()`](https://cidree.github.io/gee4r/reference/gee_feature_intersection.md)
  : Returns a feature containing the intersection of the geometries of
  two features, with the propert...
- [`gee_feature_intersects()`](https://cidree.github.io/gee4r/reference/gee_feature_intersects.md)
  : Returns true if and only if the feature geometries intersect
- [`gee_feature_length()`](https://cidree.github.io/gee4r/reference/gee_feature_length.md)
  : Returns the length of the linear parts of the geometry of a given
  feature
- [`gee_feature_perimeter()`](https://cidree.github.io/gee4r/reference/gee_feature_perimeter.md)
  : Returns the length of the perimeter of the polygonal parts of the
  geometry of a given feature
- [`gee_feature_select()`](https://cidree.github.io/gee4r/reference/gee_feature_select.md)
  : Selects properties from a feature by name or RE2-compatible regex
  and optionally renames them
- [`gee_feature_set_geometry()`](https://cidree.github.io/gee4r/reference/gee_feature_set_geometry.md)
  : Returns the feature with the geometry replaced by the specified
  geometry
- [`gee_feature_simplify()`](https://cidree.github.io/gee4r/reference/gee_feature_simplify.md)
  : Simplifies the geometry of a feature to within a given error margin
- [`gee_feature_symmetric_difference()`](https://cidree.github.io/gee4r/reference/gee_feature_symmetric_difference.md)
  : Returns a feature containing the symmetric difference between
  geometries of two features
- [`gee_feature_to_array()`](https://cidree.github.io/gee4r/reference/gee_feature_to_array.md)
  : Creates an array from the given properties of an object, which must
  all be numbers
- [`gee_feature_transform()`](https://cidree.github.io/gee4r/reference/gee_feature_transform.md)
  : Transforms the geometry of a feature to a specific projection
- [`gee_feature_union()`](https://cidree.github.io/gee4r/reference/gee_feature_union.md)
  : Returns a feature containing the union of the geometries of two
  features
- [`gee_feature_within_distance()`](https://cidree.github.io/gee4r/reference/gee_feature_within_distance.md)
  : Returns true if and only if the geometries of two features are
  within a specified distance
- [`gee_element_copy_properties()`](https://cidree.github.io/gee4r/reference/gee_element_copy_properties.md)
  : Copies metadata properties from one element to another
- [`gee_element_get()`](https://cidree.github.io/gee4r/reference/gee_element_get.md)
  : Extract a property from a feature
- [`gee_element_get_array()`](https://cidree.github.io/gee4r/reference/gee_element_get_array.md)
  : Extract a property from a feature
- [`gee_element_get_number()`](https://cidree.github.io/gee4r/reference/gee_element_get_number.md)
  : Extract a property from a feature
- [`gee_element_get_string()`](https://cidree.github.io/gee4r/reference/gee_element_get_string.md)
  : Extract a property from a feature
- [`gee_element_property_names()`](https://cidree.github.io/gee4r/reference/gee_element_property_names.md)
  : Returns the names of properties on this element
- [`gee_element_set()`](https://cidree.github.io/gee4r/reference/gee_element_set.md)
  : Overrides a metadata property of an object
- [`gee_element_to_dictionary()`](https://cidree.github.io/gee4r/reference/gee_element_to_dictionary.md)
  : Extract properties from a feature as a dictionary

## Geometry algorithms

- [`gee_geometry_area()`](https://cidree.github.io/gee4r/reference/gee_geometry_area.md)
  : Returns the area of the geometry
- [`gee_geometry_bounds()`](https://cidree.github.io/gee4r/reference/gee_geometry_bounds.md)
  : Returns the bounding rectangle of the geometry
- [`gee_geometry_buffer()`](https://cidree.github.io/gee4r/reference/gee_geometry_buffer.md)
  : Returns the input buffered by a given distance
- [`gee_geometry_centroid()`](https://cidree.github.io/gee4r/reference/gee_geometry_centroid.md)
  : Returns a point at the center of the highest-dimension components of
  the geometry
- [`gee_geometry_closest_point()`](https://cidree.github.io/gee4r/reference/gee_geometry_closest_point.md)
  : Returns the point on the right input that is nearest to the left
  input
- [`gee_geometry_closest_points()`](https://cidree.github.io/gee4r/reference/gee_geometry_closest_points.md)
  : Returns a dictionary containing up to two entries representing a
  point on each input geometry tha...
- [`gee_geometry_contained_in()`](https://cidree.github.io/gee4r/reference/gee_geometry_contained_in.md)
  : Returns true if and only if one geometry is contained in the other
- [`gee_geometry_contains()`](https://cidree.github.io/gee4r/reference/gee_geometry_contains.md)
  : Returns true if and only if one geometry contains the other
- [`gee_geometry_convex_hull()`](https://cidree.github.io/gee4r/reference/gee_geometry_convex_hull.md)
  : Returns the convex hull of the given geometry
- [`gee_geometry_coordinates()`](https://cidree.github.io/gee4r/reference/gee_geometry_coordinates.md)
  : Returns a GeoJSON-style list of the geometry's coordinates
- [`gee_geometry_covering_grid()`](https://cidree.github.io/gee4r/reference/gee_geometry_covering_grid.md)
  : Returns a collection of features that cover this geometry, where
  each feature is a rectangle in t...
- [`gee_geometry_cut_lines()`](https://cidree.github.io/gee4r/reference/gee_geometry_cut_lines.md)
  : Converts LineString, MultiLineString, and LinearRing geometries into
  a MultiLineString by cutting...
- [`gee_geometry_difference()`](https://cidree.github.io/gee4r/reference/gee_geometry_difference.md)
  : Returns the result of subtracting the 'right' geometry from the
  'left' geometry
- [`gee_geometry_disjoint()`](https://cidree.github.io/gee4r/reference/gee_geometry_disjoint.md)
  : Returns true if and only if the geometries are disjoint
- [`gee_geometry_dissolve()`](https://cidree.github.io/gee4r/reference/gee_geometry_dissolve.md)
  : Returns the union of the geometry
- [`gee_geometry_distance()`](https://cidree.github.io/gee4r/reference/gee_geometry_distance.md)
  : Returns the minimum distance between two geometries
- [`gee_geometry_edges_are_geodesics()`](https://cidree.github.io/gee4r/reference/gee_geometry_edges_are_geodesics.md)
  : Returns true if the geometry edges, if any, are geodesics along a
  spherical model of the earth; i...
- [`gee_geometry_from_s2_cell_id()`](https://cidree.github.io/gee4r/reference/gee_geometry_from_s2_cell_id.md)
  : Constructs the Polygon corresponding to an S2 cell id
- [`gee_geometry_from_s2_cell_token()`](https://cidree.github.io/gee4r/reference/gee_geometry_from_s2_cell_token.md)
  : Constructs the Polygon corresponding to an S2 cell id as a hex
  string
- [`gee_geometry_geodesic()`](https://cidree.github.io/gee4r/reference/gee_geometry_geodesic.md)
  : If false, edges are straight in the projection
- [`gee_geometry_geometries()`](https://cidree.github.io/gee4r/reference/gee_geometry_geometries.md)
  : Returns the list of geometries in a GeometryCollection, or a
  singleton list of the geometry for s...
- [`gee_geometry_intersection()`](https://cidree.github.io/gee4r/reference/gee_geometry_intersection.md)
  : Returns the intersection of the two geometries
- [`gee_geometry_intersects()`](https://cidree.github.io/gee4r/reference/gee_geometry_intersects.md)
  : Returns true if and only if the geometries intersect
- [`gee_geometry_is_unbounded()`](https://cidree.github.io/gee4r/reference/gee_geometry_is_unbounded.md)
  : Returns whether the geometry is unbounded
- [`gee_geometry_length()`](https://cidree.github.io/gee4r/reference/gee_geometry_length.md)
  : Returns the length of the linear parts of the geometry
- [`gee_geometry_perimeter()`](https://cidree.github.io/gee4r/reference/gee_geometry_perimeter.md)
  : Returns the length of the perimeter of the polygonal parts of the
  geometry
- [`gee_geometry_projection()`](https://cidree.github.io/gee4r/reference/gee_geometry_projection.md)
  : Returns the projection of the geometry
- [`gee_geometry_s2_cell()`](https://cidree.github.io/gee4r/reference/gee_geometry_s2_cell.md)
  : Constructs the Polygon corresponding to an S2 cell id
- [`gee_geometry_simplify()`](https://cidree.github.io/gee4r/reference/gee_geometry_simplify.md)
  : Simplifies the geometry to within a given error margin
- [`gee_geometry_symmetric_difference()`](https://cidree.github.io/gee4r/reference/gee_geometry_symmetric_difference.md)
  : Returns the symmetric difference between two geometries
- [`gee_geometry_transform()`](https://cidree.github.io/gee4r/reference/gee_geometry_transform.md)
  : Transforms the geometry to a specific projection
- [`gee_geometry_type()`](https://cidree.github.io/gee4r/reference/gee_geometry_type.md)
  : Returns the GeoJSON type of the geometry
- [`gee_geometry_union()`](https://cidree.github.io/gee4r/reference/gee_geometry_union.md)
  : Returns the union of the two geometries
- [`gee_geometry_within_distance()`](https://cidree.github.io/gee4r/reference/gee_geometry_within_distance.md)
  : Returns true if and only if the geometries are within a specified
  distance
- [`gee_geometry_constructors_b_box()`](https://cidree.github.io/gee4r/reference/gee_geometry_constructors_b_box.md)
  : Constructs a rectangle whose edges are lines of latitude and
  longitude
- [`gee_geometry_constructors_line_string()`](https://cidree.github.io/gee4r/reference/gee_geometry_constructors_line_string.md)
  : Constructs a LineString from the given coordinates
- [`gee_geometry_constructors_linear_ring()`](https://cidree.github.io/gee4r/reference/gee_geometry_constructors_linear_ring.md)
  : Constructs a LinearRing from the given coordinates, automatically
  adding the first point at the e...
- [`gee_geometry_constructors_multi_geometry()`](https://cidree.github.io/gee4r/reference/gee_geometry_constructors_multi_geometry.md)
  : Constructs a MultiGeometry from the given list of geometry elements
- [`gee_geometry_constructors_multi_line_string()`](https://cidree.github.io/gee4r/reference/gee_geometry_constructors_multi_line_string.md)
  : Constructs a MultiLineString from the given coordinates
- [`gee_geometry_constructors_multi_point()`](https://cidree.github.io/gee4r/reference/gee_geometry_constructors_multi_point.md)
  : Constructs a MultiPoint from the given coordinates
- [`gee_geometry_constructors_multi_polygon()`](https://cidree.github.io/gee4r/reference/gee_geometry_constructors_multi_polygon.md)
  : Constructs a MultiPolygon from the given coordinates
- [`gee_geometry_constructors_point()`](https://cidree.github.io/gee4r/reference/gee_geometry_constructors_point.md)
  : Constructs a new Point from the given x,y coordinates
- [`gee_geometry_constructors_polygon()`](https://cidree.github.io/gee4r/reference/gee_geometry_constructors_polygon.md)
  : Constructs a Polygon from the given coordinates
- [`gee_geometry_constructors_rectangle()`](https://cidree.github.io/gee4r/reference/gee_geometry_constructors_rectangle.md)
  : Constructs a rectangular polygon from the given corner points

## Reducer algorithms

- [`gee_reducer_all_non_zero()`](https://cidree.github.io/gee4r/reference/gee_reducer_all_non_zero.md)
  : Returns a Reducer that returns 1 if all of its inputs are non-zero,
  0 otherwise
- [`gee_reducer_and()`](https://cidree.github.io/gee4r/reference/gee_reducer_and.md)
  : Returns a Reducer that returns 1 if all of its inputs are non-zero,
  0 otherwise
- [`gee_reducer_any_non_zero()`](https://cidree.github.io/gee4r/reference/gee_reducer_any_non_zero.md)
  : Returns a Reducer that returns 1 if any of its inputs are non-zero,
  0 otherwise
- [`gee_reducer_auto_histogram()`](https://cidree.github.io/gee4r/reference/gee_reducer_auto_histogram.md)
  : Create a reducer that will compute a histogram of the inputs
- [`gee_reducer_bitwise_and()`](https://cidree.github.io/gee4r/reference/gee_reducer_bitwise_and.md)
  : Returns a Reducer that computes the bitwise-and summation of its
  inputs
- [`gee_reducer_bitwise_or()`](https://cidree.github.io/gee4r/reference/gee_reducer_bitwise_or.md)
  : Returns a Reducer that computes the bitwise-or summation of its
  inputs
- [`gee_reducer_centered_covariance()`](https://cidree.github.io/gee4r/reference/gee_reducer_centered_covariance.md)
  : Creates a reducer that reduces some number of 1-D arrays of the same
  length N to a covariance mat...
- [`gee_reducer_circular_mean()`](https://cidree.github.io/gee4r/reference/gee_reducer_circular_mean.md)
  : Returns a Reducer that computes the (weighted) circular mean of its
  inputs, which are expected to...
- [`gee_reducer_circular_stddev()`](https://cidree.github.io/gee4r/reference/gee_reducer_circular_stddev.md)
  : Returns a Reducer that computes the (weighted) circular standard
  deviation of its inputs, which a...
- [`gee_reducer_circular_variance()`](https://cidree.github.io/gee4r/reference/gee_reducer_circular_variance.md)
  : Returns a Reducer that computes the (weighted) circular variance of
  its inputs, which are expecte...
- [`gee_reducer_combine()`](https://cidree.github.io/gee4r/reference/gee_reducer_combine.md)
  : Creates a Reducer that runs two reducers in parallel
- [`gee_reducer_count()`](https://cidree.github.io/gee4r/reference/gee_reducer_count.md)
  : Returns a Reducer that computes the number of non-null inputs
- [`gee_reducer_count_distinct()`](https://cidree.github.io/gee4r/reference/gee_reducer_count_distinct.md)
  : Returns a Reducer that computes the number of distinct inputs
- [`gee_reducer_count_distinct_non_null()`](https://cidree.github.io/gee4r/reference/gee_reducer_count_distinct_non_null.md)
  : Returns a Reducer that computes the number of distinct inputs,
  ignoring nulls
- [`gee_reducer_count_every()`](https://cidree.github.io/gee4r/reference/gee_reducer_count_every.md)
  : Returns a Reducer that computes the number of inputs
- [`gee_reducer_count_runs()`](https://cidree.github.io/gee4r/reference/gee_reducer_count_runs.md)
  : Returns a Reducer that computes the number of runs of distinct,
  non-null inputs
- [`gee_reducer_covariance()`](https://cidree.github.io/gee4r/reference/gee_reducer_covariance.md)
  : Creates a reducer that reduces some number of 1-D arrays of the same
  length N to a covariance mat...
- [`gee_reducer_disaggregate()`](https://cidree.github.io/gee4r/reference/gee_reducer_disaggregate.md)
  : Separates aggregate inputs (Arrays, Lists, or Dictionaries) into
  individual items that are then e...
- [`gee_reducer_first()`](https://cidree.github.io/gee4r/reference/gee_reducer_first.md)
  : Returns a Reducer that returns the first of its inputs
- [`gee_reducer_first_non_null()`](https://cidree.github.io/gee4r/reference/gee_reducer_first_non_null.md)
  : Returns a Reducer that returns the first of its non-null inputs
- [`gee_reducer_fixed2_d_histogram()`](https://cidree.github.io/gee4r/reference/gee_reducer_fixed2_d_histogram.md)
  : Creates a reducer that will compute a 2D histogram of the inputs
  using a fixed number of fixed-wi...
- [`gee_reducer_fixed_histogram()`](https://cidree.github.io/gee4r/reference/gee_reducer_fixed_histogram.md)
  : Creates a reducer that will compute a histogram of the inputs using
  a fixed number of fixed width...
- [`gee_reducer_for_each()`](https://cidree.github.io/gee4r/reference/gee_reducer_for_each.md)
  : Creates a Reducer by combining a copy of the given reducer for each
  output name in the given list
- [`gee_reducer_for_each_band()`](https://cidree.github.io/gee4r/reference/gee_reducer_for_each_band.md)
  : Creates a Reducer by combining a copy of the given reducer for each
  band in the given image using...
- [`gee_reducer_for_each_element()`](https://cidree.github.io/gee4r/reference/gee_reducer_for_each_element.md)
  : Separately reduces each position in array inputs of equal shape,
  producing an array output of the...
- [`gee_reducer_frequency_histogram()`](https://cidree.github.io/gee4r/reference/gee_reducer_frequency_histogram.md)
  : Returns a Reducer that returns a (weighted) frequency table of its
  inputs
- [`gee_reducer_geometric_median()`](https://cidree.github.io/gee4r/reference/gee_reducer_geometric_median.md)
  : Creates a reducer that computes the geometric median across a set of
  inputs
- [`gee_reducer_get_outputs()`](https://cidree.github.io/gee4r/reference/gee_reducer_get_outputs.md)
  : Returns a list of the output names of the given reducer
- [`gee_reducer_group()`](https://cidree.github.io/gee4r/reference/gee_reducer_group.md)
  : Groups reducer records by the value of a given input and reduces
  each group with the given reducer
- [`gee_reducer_histogram()`](https://cidree.github.io/gee4r/reference/gee_reducer_histogram.md)
  : Create a reducer that will compute a histogram of the inputs
- [`gee_reducer_interval_mean()`](https://cidree.github.io/gee4r/reference/gee_reducer_interval_mean.md)
  : Creates a Reducer to compute the mean of all inputs in the specified
  percentile range
- [`gee_reducer_kendalls_correlation()`](https://cidree.github.io/gee4r/reference/gee_reducer_kendalls_correlation.md)
  : Creates a reducer that computes the Kendall's Tau-b rank correlation
- [`gee_reducer_kurtosis()`](https://cidree.github.io/gee4r/reference/gee_reducer_kurtosis.md)
  : Returns a Reducer that Computes the kurtosis of its inputs
- [`gee_reducer_last()`](https://cidree.github.io/gee4r/reference/gee_reducer_last.md)
  : Returns a Reducer that returns the last of its inputs
- [`gee_reducer_last_non_null()`](https://cidree.github.io/gee4r/reference/gee_reducer_last_non_null.md)
  : Returns a Reducer that returns the last of its non-null inputs
- [`gee_reducer_linear_fit()`](https://cidree.github.io/gee4r/reference/gee_reducer_linear_fit.md)
  : Returns a Reducer that computes the slope and offset for a
  (weighted) linear regression of 2 inputs
- [`gee_reducer_linear_regression()`](https://cidree.github.io/gee4r/reference/gee_reducer_linear_regression.md)
  : Creates a reducer that computes a linear least squares regression
  with numX independent variables...
- [`gee_reducer_max()`](https://cidree.github.io/gee4r/reference/gee_reducer_max.md)
  : Creates a reducer that outputs the maximum value of its (first)
  input
- [`gee_reducer_mean()`](https://cidree.github.io/gee4r/reference/gee_reducer_mean.md)
  : Returns a Reducer that computes the (weighted) arithmetic mean of
  its inputs
- [`gee_reducer_median()`](https://cidree.github.io/gee4r/reference/gee_reducer_median.md)
  : Create a reducer that will compute the median of the inputs
- [`gee_reducer_min()`](https://cidree.github.io/gee4r/reference/gee_reducer_min.md)
  : Creates a reducer that outputs the minimum value of its (first)
  input
- [`gee_reducer_min_max()`](https://cidree.github.io/gee4r/reference/gee_reducer_min_max.md)
  : Returns a Reducer that computes the minimum and maximum of its
  inputs
- [`gee_reducer_mode()`](https://cidree.github.io/gee4r/reference/gee_reducer_mode.md)
  : Create a reducer that will compute the mode of the inputs
- [`gee_reducer_or()`](https://cidree.github.io/gee4r/reference/gee_reducer_or.md)
  : Returns a Reducer that returns 1 if any of its inputs are non-zero,
  0 otherwise
- [`gee_reducer_pearsons_correlation()`](https://cidree.github.io/gee4r/reference/gee_reducer_pearsons_correlation.md)
  : Creates a two-input reducer that computes Pearson's product-moment
  correlation coefficient and th...
- [`gee_reducer_percentile()`](https://cidree.github.io/gee4r/reference/gee_reducer_percentile.md)
  : Create a reducer that will compute the specified percentiles, e.g
- [`gee_reducer_product()`](https://cidree.github.io/gee4r/reference/gee_reducer_product.md)
  : Returns a Reducer that computes the product of its inputs
- [`gee_reducer_repeat()`](https://cidree.github.io/gee4r/reference/gee_reducer_repeat.md)
  : Creates a Reducer by combining the specified number of copies of the
  given reducer
- [`gee_reducer_ridge_regression()`](https://cidree.github.io/gee4r/reference/gee_reducer_ridge_regression.md)
  : Creates a reducer that computes a ridge regression with numX
  independent variables (not including...
- [`gee_reducer_robust_linear_regression()`](https://cidree.github.io/gee4r/reference/gee_reducer_robust_linear_regression.md)
  : Creates a reducer that computes a robust least squares regression
  with numX independent variables...
- [`gee_reducer_sample_std_dev()`](https://cidree.github.io/gee4r/reference/gee_reducer_sample_std_dev.md)
  : Returns a Reducer that computes the sample standard deviation of its
  inputs
- [`gee_reducer_sample_variance()`](https://cidree.github.io/gee4r/reference/gee_reducer_sample_variance.md)
  : Returns a Reducer that computes the sample variance of its inputs
- [`gee_reducer_sens_slope()`](https://cidree.github.io/gee4r/reference/gee_reducer_sens_slope.md)
  : Creates a two-input reducer that computes the Sen's slope estimator
- [`gee_reducer_set_outputs()`](https://cidree.github.io/gee4r/reference/gee_reducer_set_outputs.md)
  : Returns a Reducer with the same inputs as the given Reducer, but
  with outputs renamed and/or removed
- [`gee_reducer_skew()`](https://cidree.github.io/gee4r/reference/gee_reducer_skew.md)
  : Returns a Reducer that Computes the skewness of its inputs
- [`gee_reducer_spearmans_correlation()`](https://cidree.github.io/gee4r/reference/gee_reducer_spearmans_correlation.md)
  : Creates a two-input reducer that computes the Spearman's rank-moment
  correlation
- [`gee_reducer_split_weights()`](https://cidree.github.io/gee4r/reference/gee_reducer_split_weights.md)
  : Returns a Reducer with the same outputs as the given Reducer, but
  with each weighted input replac...
- [`gee_reducer_std_dev()`](https://cidree.github.io/gee4r/reference/gee_reducer_std_dev.md)
  : Returns a Reducer that computes the standard deviation of its inputs
- [`gee_reducer_sum()`](https://cidree.github.io/gee4r/reference/gee_reducer_sum.md)
  : Returns a Reducer that computes the (weighted) sum of its inputs
- [`gee_reducer_to_collection()`](https://cidree.github.io/gee4r/reference/gee_reducer_to_collection.md)
  : Returns a reducer that collects its inputs into a FeatureCollection
- [`gee_reducer_to_list()`](https://cidree.github.io/gee4r/reference/gee_reducer_to_list.md)
  : Creates a reducer that collects its inputs into a list, optionally
  grouped into tuples
- [`gee_reducer_unweighted()`](https://cidree.github.io/gee4r/reference/gee_reducer_unweighted.md)
  : Returns a Reducer with the same inputs and outputs as the given
  Reducer, but with no weighted inputs
- [`gee_reducer_variance()`](https://cidree.github.io/gee4r/reference/gee_reducer_variance.md)
  : Returns a Reducer that computes the variance of its inputs

## Filter and Join algorithms

- [`gee_filter_area()`](https://cidree.github.io/gee4r/reference/gee_filter_area.md)
  : Returns a filter that passes if the specified geometry has an area
  within the given range (inclus...
- [`gee_filter_calendar_range()`](https://cidree.github.io/gee4r/reference/gee_filter_calendar_range.md)
  : Returns a filter that passes if the object's timestamp falls within
  the given range of a calendar...
- [`gee_filter_contains()`](https://cidree.github.io/gee4r/reference/gee_filter_contains.md)
  : Creates a unary or binary filter that passes if the left geometry
  contains the right geometry (em...
- [`gee_filter_date_range_contains()`](https://cidree.github.io/gee4r/reference/gee_filter_date_range_contains.md)
  : Creates a unary or binary filter that passes if the left operand, a
  date range, contains the righ...
- [`gee_filter_day_of_year()`](https://cidree.github.io/gee4r/reference/gee_filter_day_of_year.md)
  : Returns a filter that passes if the object's timestamp falls within
  the given day-of-year range
- [`gee_filter_disjoint()`](https://cidree.github.io/gee4r/reference/gee_filter_disjoint.md)
  : Creates a unary or binary filter that passes unless the left
  geometry intersects the right geometry
- [`gee_filter_equals()`](https://cidree.github.io/gee4r/reference/gee_filter_equals.md)
  : Creates a unary or binary filter that passes if the operands are
  equal
- [`gee_filter_expression()`](https://cidree.github.io/gee4r/reference/gee_filter_expression.md)
  : Constructs a filter tree from a string
- [`gee_filter_greater_than()`](https://cidree.github.io/gee4r/reference/gee_filter_greater_than.md)
  : Creates a unary or binary filter that passes if the left operand is
  greater than the right operand
- [`gee_filter_greater_than_or_equals()`](https://cidree.github.io/gee4r/reference/gee_filter_greater_than_or_equals.md)
  : Creates a unary or binary filter that passes unless the left operand
  is less than the right operand
- [`gee_filter_has_type()`](https://cidree.github.io/gee4r/reference/gee_filter_has_type.md)
  : Creates a unary or binary filter that passes if the left operand has
  the type, or is a subtype of...
- [`gee_filter_intersects()`](https://cidree.github.io/gee4r/reference/gee_filter_intersects.md)
  : Creates a unary or binary filter that passes if the left geometry
  intersects the right geometry
- [`gee_filter_is_contained()`](https://cidree.github.io/gee4r/reference/gee_filter_is_contained.md)
  : Creates a unary or binary filter that passes if the right geometry
  contains the left geometry (em...
- [`gee_filter_less_than()`](https://cidree.github.io/gee4r/reference/gee_filter_less_than.md)
  : Creates a unary or binary filter that passes if the left operand is
  less than the right operand
- [`gee_filter_less_than_or_equals()`](https://cidree.github.io/gee4r/reference/gee_filter_less_than_or_equals.md)
  : Creates a unary or binary filter that passes unless the left operand
  is greater than the right op...
- [`gee_filter_list_contains()`](https://cidree.github.io/gee4r/reference/gee_filter_list_contains.md)
  : Creates a unary or binary filter that passes if the left operand, a
  list, contains the right operand
- [`gee_filter_max_difference()`](https://cidree.github.io/gee4r/reference/gee_filter_max_difference.md)
  : Creates a unary or binary filter that passes if the left and right
  operands, both numbers, are wi...
- [`gee_filter_not()`](https://cidree.github.io/gee4r/reference/gee_filter_not.md)
  : Returns a filter that passes if the provided filter fails
- [`gee_filter_not_equals()`](https://cidree.github.io/gee4r/reference/gee_filter_not_equals.md)
  : Creates a unary or binary filter that passes unless the operands are
  equal
- [`gee_filter_not_null()`](https://cidree.github.io/gee4r/reference/gee_filter_not_null.md)
  : Returns a filter that passes if all the named properties are not
  null
- [`gee_filter_range_contains()`](https://cidree.github.io/gee4r/reference/gee_filter_range_contains.md)
  : Returns a filter that passes if the value of the selected field is
  in the specified range (inclus...
- [`gee_filter_string_contains()`](https://cidree.github.io/gee4r/reference/gee_filter_string_contains.md)
  : Creates a unary or binary filter that passes if the left operand, a
  string, contains the right op...
- [`gee_filter_string_ends_with()`](https://cidree.github.io/gee4r/reference/gee_filter_string_ends_with.md)
  : Creates a unary or binary filter that passes if the left operand, a
  string, ends with the right o...
- [`gee_filter_string_starts_with()`](https://cidree.github.io/gee4r/reference/gee_filter_string_starts_with.md)
  : Creates a unary or binary filter that passes if the left operand, a
  string, starts with the right...
- [`gee_filter_within_distance()`](https://cidree.github.io/gee4r/reference/gee_filter_within_distance.md)
  : Creates a unary or binary filter that passes if the left geometry is
  within a specified distance ...
- [`gee_join_apply()`](https://cidree.github.io/gee4r/reference/gee_join_apply.md)
  : Joins two collections
- [`gee_join_inner()`](https://cidree.github.io/gee4r/reference/gee_join_inner.md)
  : Returns a join that pairs elements from the primary collection with
  matching elements from the se...
- [`gee_join_inverted()`](https://cidree.github.io/gee4r/reference/gee_join_inverted.md)
  : Returns a join that produces the elements of the primary collection
  that match no elements of the...
- [`gee_join_save_all()`](https://cidree.github.io/gee4r/reference/gee_join_save_all.md)
  : Returns a join that pairs each element from the first collection
  with a group of matching element...
- [`gee_join_save_best()`](https://cidree.github.io/gee4r/reference/gee_join_save_best.md)
  : Returns a join that pairs each element from the first collection
  with a matching element from the...
- [`gee_join_save_first()`](https://cidree.github.io/gee4r/reference/gee_join_save_first.md)
  : Returns a join that pairs each element from the first collection
  with a matching element from the...
- [`gee_join_simple()`](https://cidree.github.io/gee4r/reference/gee_join_simple.md)
  : Returns a join that produces the elements of the primary collection
  that match any element of the...

## Number, String, List, Dictionary and Date algorithms

- [`gee_number_abs()`](https://cidree.github.io/gee4r/reference/gee_number_abs.md)
  : Computes the absolute value of the input
- [`gee_number_acos()`](https://cidree.github.io/gee4r/reference/gee_number_acos.md)
  : Computes the arccosine in radians of the input
- [`gee_number_add()`](https://cidree.github.io/gee4r/reference/gee_number_add.md)
  : Adds the first value to the second
- [`gee_number_and()`](https://cidree.github.io/gee4r/reference/gee_number_and.md)
  : Returns 1 if and only if both values are non-zero
- [`gee_number_asin()`](https://cidree.github.io/gee4r/reference/gee_number_asin.md)
  : Computes the arcsine in radians of the input
- [`gee_number_atan()`](https://cidree.github.io/gee4r/reference/gee_number_atan.md)
  : Computes the arctangent in radians of the input
- [`gee_number_atan2()`](https://cidree.github.io/gee4r/reference/gee_number_atan2.md)
  : Calculates the angle formed by the 2D vector \[x, y\]
- [`gee_number_bit_count()`](https://cidree.github.io/gee4r/reference/gee_number_bit_count.md)
  : Calculates the number of one-bits in the 64-bit two's complement
  binary representation of the input
- [`gee_number_bitwise_and()`](https://cidree.github.io/gee4r/reference/gee_number_bitwise_and.md)
  : Calculates the bitwise AND of the input values
- [`gee_number_bitwise_not()`](https://cidree.github.io/gee4r/reference/gee_number_bitwise_not.md)
  : Calculates the bitwise NOT of the input, in the smallest signed
  integer type that can hold the input
- [`gee_number_bitwise_or()`](https://cidree.github.io/gee4r/reference/gee_number_bitwise_or.md)
  : Calculates the bitwise OR of the input values
- [`gee_number_bitwise_xor()`](https://cidree.github.io/gee4r/reference/gee_number_bitwise_xor.md)
  : Calculates the bitwise XOR of the input values
- [`gee_number_byte()`](https://cidree.github.io/gee4r/reference/gee_number_byte.md)
  : Casts the input value to an unsigned 8-bit integer
- [`gee_number_cbrt()`](https://cidree.github.io/gee4r/reference/gee_number_cbrt.md)
  : Computes the cube root of the input
- [`gee_number_ceil()`](https://cidree.github.io/gee4r/reference/gee_number_ceil.md)
  : Computes the smallest integer greater than or equal to the input
- [`gee_number_clamp()`](https://cidree.github.io/gee4r/reference/gee_number_clamp.md)
  : Clamps the value to lie within the range of min to max
- [`gee_number_cos()`](https://cidree.github.io/gee4r/reference/gee_number_cos.md)
  : Computes the cosine of the input in radians
- [`gee_number_cosh()`](https://cidree.github.io/gee4r/reference/gee_number_cosh.md)
  : Computes the hyperbolic cosine of the input
- [`gee_number_digamma()`](https://cidree.github.io/gee4r/reference/gee_number_digamma.md)
  : Computes the digamma function of the input
- [`gee_number_divide()`](https://cidree.github.io/gee4r/reference/gee_number_divide.md)
  : Divides the first value by the second, returning 0 for division by 0
- [`gee_number_double()`](https://cidree.github.io/gee4r/reference/gee_number_double.md)
  : Casts the input value to a 64-bit float
- [`gee_number_eq()`](https://cidree.github.io/gee4r/reference/gee_number_eq.md)
  : Returns 1 if and only if the first value is equal to the second
- [`gee_number_erf()`](https://cidree.github.io/gee4r/reference/gee_number_erf.md)
  : Computes the error function of the input
- [`gee_number_erf_inv()`](https://cidree.github.io/gee4r/reference/gee_number_erf_inv.md)
  : Computes the inverse error function of the input
- [`gee_number_erfc()`](https://cidree.github.io/gee4r/reference/gee_number_erfc.md)
  : Computes the complementary error function of the input
- [`gee_number_erfc_inv()`](https://cidree.github.io/gee4r/reference/gee_number_erfc_inv.md)
  : Computes the inverse complementary error function of the input
- [`gee_number_exp()`](https://cidree.github.io/gee4r/reference/gee_number_exp.md)
  : Computes the Euler's number e raised to the power of the input
- [`gee_number_expression()`](https://cidree.github.io/gee4r/reference/gee_number_expression.md)
  : Computes a numeric expression
- [`gee_number_first()`](https://cidree.github.io/gee4r/reference/gee_number_first.md)
  : Selects the value of the first value
- [`gee_number_first_non_zero()`](https://cidree.github.io/gee4r/reference/gee_number_first_non_zero.md)
  : Selects the first value if it is non-zero, and the second value
  otherwise
- [`gee_number_float()`](https://cidree.github.io/gee4r/reference/gee_number_float.md)
  : Casts the input value to a 32-bit float
- [`gee_number_floor()`](https://cidree.github.io/gee4r/reference/gee_number_floor.md)
  : Computes the largest integer less than or equal to the input
- [`gee_number_format()`](https://cidree.github.io/gee4r/reference/gee_number_format.md)
  : Convert a number to a string using printf-style formatting
- [`gee_number_gamma()`](https://cidree.github.io/gee4r/reference/gee_number_gamma.md)
  : Computes the gamma function of the input
- [`gee_number_gammainc()`](https://cidree.github.io/gee4r/reference/gee_number_gammainc.md)
  : Calculates the regularized lower incomplete Gamma function
  gamma(x,a)
- [`gee_number_gt()`](https://cidree.github.io/gee4r/reference/gee_number_gt.md)
  : Returns 1 if and only if the first value is greater than the second
- [`gee_number_gte()`](https://cidree.github.io/gee4r/reference/gee_number_gte.md)
  : Returns 1 if and only if the first value is greater than or equal to
  the second
- [`gee_number_hypot()`](https://cidree.github.io/gee4r/reference/gee_number_hypot.md)
  : Calculates the magnitude of the 2D vector \[x, y\]
- [`gee_number_int()`](https://cidree.github.io/gee4r/reference/gee_number_int.md)
  : Casts the input value to a signed 32-bit integer
- [`gee_number_int16()`](https://cidree.github.io/gee4r/reference/gee_number_int16.md)
  : Casts the input value to a signed 16-bit integer
- [`gee_number_int32()`](https://cidree.github.io/gee4r/reference/gee_number_int32.md)
  : Casts the input value to a signed 32-bit integer
- [`gee_number_int64()`](https://cidree.github.io/gee4r/reference/gee_number_int64.md)
  : Casts the input value to a signed 64-bit integer
- [`gee_number_int8()`](https://cidree.github.io/gee4r/reference/gee_number_int8.md)
  : Casts the input value to a signed 8-bit integer
- [`gee_number_lanczos()`](https://cidree.github.io/gee4r/reference/gee_number_lanczos.md)
  : Computes the Lanczos approximation of the input
- [`gee_number_left_shift()`](https://cidree.github.io/gee4r/reference/gee_number_left_shift.md)
  : Calculates the left shift of the \`left\` bits
- [`gee_number_log()`](https://cidree.github.io/gee4r/reference/gee_number_log.md)
  : Computes the natural logarithm of the input
- [`gee_number_log10()`](https://cidree.github.io/gee4r/reference/gee_number_log10.md)
  : Computes the base-10 logarithm of the input
- [`gee_number_long()`](https://cidree.github.io/gee4r/reference/gee_number_long.md)
  : Casts the input value to a signed 64-bit integer
- [`gee_number_lt()`](https://cidree.github.io/gee4r/reference/gee_number_lt.md)
  : Returns 1 if and only if the first value is less than the second
- [`gee_number_lte()`](https://cidree.github.io/gee4r/reference/gee_number_lte.md)
  : Returns 1 if and only if the first value is less than or equal to
  the second
- [`gee_number_max()`](https://cidree.github.io/gee4r/reference/gee_number_max.md)
  : Selects the maximum of the first and second values
- [`gee_number_min()`](https://cidree.github.io/gee4r/reference/gee_number_min.md)
  : Selects the minimum of the first and second values
- [`gee_number_mod()`](https://cidree.github.io/gee4r/reference/gee_number_mod.md)
  : Calculates the remainder of the first value divided by the second
- [`gee_number_multiply()`](https://cidree.github.io/gee4r/reference/gee_number_multiply.md)
  : Multiplies the first value by the second
- [`gee_number_neq()`](https://cidree.github.io/gee4r/reference/gee_number_neq.md)
  : Returns 1 if and only if the first value is not equal to the second
- [`gee_number_not()`](https://cidree.github.io/gee4r/reference/gee_number_not.md)
  : Returns 0 if the input is non-zero, and 1 otherwise
- [`gee_number_or()`](https://cidree.github.io/gee4r/reference/gee_number_or.md)
  : Returns 1 if and only if either input value is non-zero
- [`gee_number_parse()`](https://cidree.github.io/gee4r/reference/gee_number_parse.md)
  : Convert a string to a number
- [`gee_number_pow()`](https://cidree.github.io/gee4r/reference/gee_number_pow.md)
  : Raises the first value to the power of the second
- [`gee_number_right_shift()`](https://cidree.github.io/gee4r/reference/gee_number_right_shift.md)
  : Calculates the signed right shift of the \`left\` value by \`right\`
  bits
- [`gee_number_round()`](https://cidree.github.io/gee4r/reference/gee_number_round.md)
  : Computes the integer nearest to the input
- [`gee_number_short()`](https://cidree.github.io/gee4r/reference/gee_number_short.md)
  : Casts the input value to a signed 16-bit integer
- [`gee_number_signum()`](https://cidree.github.io/gee4r/reference/gee_number_signum.md)
  : Computes the signum function (sign) of the input; 0 if the input is
  0, 1 if the input is greater ...
- [`gee_number_sin()`](https://cidree.github.io/gee4r/reference/gee_number_sin.md)
  : Computes the sine of the input in radians
- [`gee_number_sinh()`](https://cidree.github.io/gee4r/reference/gee_number_sinh.md)
  : Computes the hyperbolic sine of the input
- [`gee_number_sqrt()`](https://cidree.github.io/gee4r/reference/gee_number_sqrt.md)
  : Computes the square root of the input
- [`gee_number_subtract()`](https://cidree.github.io/gee4r/reference/gee_number_subtract.md)
  : Subtracts the second value from the first
- [`gee_number_tan()`](https://cidree.github.io/gee4r/reference/gee_number_tan.md)
  : Computes the tangent of the input in radians
- [`gee_number_tanh()`](https://cidree.github.io/gee4r/reference/gee_number_tanh.md)
  : Computes the hyperbolic tangent of the input
- [`gee_number_to_byte()`](https://cidree.github.io/gee4r/reference/gee_number_to_byte.md)
  : Casts the input value to an unsigned 8-bit integer
- [`gee_number_to_double()`](https://cidree.github.io/gee4r/reference/gee_number_to_double.md)
  : Casts the input value to a 64-bit float
- [`gee_number_to_float()`](https://cidree.github.io/gee4r/reference/gee_number_to_float.md)
  : Casts the input value to a 32-bit float
- [`gee_number_to_int()`](https://cidree.github.io/gee4r/reference/gee_number_to_int.md)
  : Casts the input value to a signed 32-bit integer
- [`gee_number_to_int16()`](https://cidree.github.io/gee4r/reference/gee_number_to_int16.md)
  : Casts the input value to a signed 16-bit integer
- [`gee_number_to_int32()`](https://cidree.github.io/gee4r/reference/gee_number_to_int32.md)
  : Casts the input value to a signed 32-bit integer
- [`gee_number_to_int64()`](https://cidree.github.io/gee4r/reference/gee_number_to_int64.md)
  : Casts the input value to a signed 64-bit integer
- [`gee_number_to_int8()`](https://cidree.github.io/gee4r/reference/gee_number_to_int8.md)
  : Casts the input value to a signed 8-bit integer
- [`gee_number_to_long()`](https://cidree.github.io/gee4r/reference/gee_number_to_long.md)
  : Casts the input value to a signed 64-bit integer
- [`gee_number_to_short()`](https://cidree.github.io/gee4r/reference/gee_number_to_short.md)
  : Casts the input value to a signed 16-bit integer
- [`gee_number_to_uint16()`](https://cidree.github.io/gee4r/reference/gee_number_to_uint16.md)
  : Casts the input value to an unsigned 16-bit integer
- [`gee_number_to_uint32()`](https://cidree.github.io/gee4r/reference/gee_number_to_uint32.md)
  : Casts the input value to an unsigned 32-bit integer
- [`gee_number_to_uint8()`](https://cidree.github.io/gee4r/reference/gee_number_to_uint8.md)
  : Casts the input value to an unsigned 8-bit integer
- [`gee_number_trigamma()`](https://cidree.github.io/gee4r/reference/gee_number_trigamma.md)
  : Computes the trigamma function of the input
- [`gee_number_uint16()`](https://cidree.github.io/gee4r/reference/gee_number_uint16.md)
  : Casts the input value to an unsigned 16-bit integer
- [`gee_number_uint32()`](https://cidree.github.io/gee4r/reference/gee_number_uint32.md)
  : Casts the input value to an unsigned 32-bit integer
- [`gee_number_uint8()`](https://cidree.github.io/gee4r/reference/gee_number_uint8.md)
  : Casts the input value to an unsigned 8-bit integer
- [`gee_number_unit_scale()`](https://cidree.github.io/gee4r/reference/gee_number_unit_scale.md)
  : Scales the input so that the range of input values \[min, max\]
  becomes \[0, 1\]
- [`gee_string_cat()`](https://cidree.github.io/gee4r/reference/gee_string_cat.md)
  : Concatenates two strings
- [`gee_string_compare_to()`](https://cidree.github.io/gee4r/reference/gee_string_compare_to.md)
  : Compares two strings lexicographically
- [`gee_string_decode_json()`](https://cidree.github.io/gee4r/reference/gee_string_decode_json.md)
  : Decodes a JSON string
- [`gee_string_encode_json()`](https://cidree.github.io/gee4r/reference/gee_string_encode_json.md)
  : Encodes an object to JSON
- [`gee_string_equals()`](https://cidree.github.io/gee4r/reference/gee_string_equals.md)
  : Checks for string equality with a given object
- [`gee_string_index()`](https://cidree.github.io/gee4r/reference/gee_string_index.md)
  : Searches a string for the first occurrence of a substring
- [`gee_string_length()`](https://cidree.github.io/gee4r/reference/gee_string_length.md)
  : Returns the length of a string
- [`gee_string_match()`](https://cidree.github.io/gee4r/reference/gee_string_match.md)
  : Matches a string against a regular expression
- [`gee_string_replace()`](https://cidree.github.io/gee4r/reference/gee_string_replace.md)
  : Returns a new string with some or all matches of a pattern replaced
- [`gee_string_rindex()`](https://cidree.github.io/gee4r/reference/gee_string_rindex.md)
  : Searches a string for the last occurrence of a substring
- [`gee_string_slice()`](https://cidree.github.io/gee4r/reference/gee_string_slice.md)
  : Returns a substring of the given string
- [`gee_string_split()`](https://cidree.github.io/gee4r/reference/gee_string_split.md)
  : Splits a string on a regular expression, returning a list of strings
- [`gee_string_to_lower_case()`](https://cidree.github.io/gee4r/reference/gee_string_to_lower_case.md)
  : Converts all of the characters in a string to lower case
- [`gee_string_to_upper_case()`](https://cidree.github.io/gee4r/reference/gee_string_to_upper_case.md)
  : Converts all of the characters in a string to upper case
- [`gee_string_trim()`](https://cidree.github.io/gee4r/reference/gee_string_trim.md)
  : Returns a string whose value is the original string, with any
  leading and trailing whitespace rem...
- [`gee_list_add()`](https://cidree.github.io/gee4r/reference/gee_list_add.md)
  : Appends the element to the end of list
- [`gee_list_cat()`](https://cidree.github.io/gee4r/reference/gee_list_cat.md)
  : Concatenates the contents of other onto list
- [`gee_list_contains()`](https://cidree.github.io/gee4r/reference/gee_list_contains.md)
  : Returns true if list contains element
- [`gee_list_contains_all()`](https://cidree.github.io/gee4r/reference/gee_list_contains_all.md)
  : Returns true if list contains all of the elements of other,
  regardless of order
- [`gee_list_distinct()`](https://cidree.github.io/gee4r/reference/gee_list_distinct.md)
  : Returns a copy of list without duplicate elements
- [`gee_list_equals()`](https://cidree.github.io/gee4r/reference/gee_list_equals.md)
  : Returns true if list contains the same elements as other, in the
  same order
- [`gee_list_filter()`](https://cidree.github.io/gee4r/reference/gee_list_filter.md)
  : Filters a list to only the elements that match the given filter
- [`gee_list_flatten()`](https://cidree.github.io/gee4r/reference/gee_list_flatten.md)
  : Flattens any sublists into a single list
- [`gee_list_frequency()`](https://cidree.github.io/gee4r/reference/gee_list_frequency.md)
  : Returns the number of elements in list equal to element
- [`gee_list_get()`](https://cidree.github.io/gee4r/reference/gee_list_get.md)
  : Returns the element at the specified position in list
- [`gee_list_get_array()`](https://cidree.github.io/gee4r/reference/gee_list_get_array.md)
  : Returns the array at the specified position in list
- [`gee_list_get_geometry()`](https://cidree.github.io/gee4r/reference/gee_list_get_geometry.md)
  : Returns the geometry at the specified position in list
- [`gee_list_get_number()`](https://cidree.github.io/gee4r/reference/gee_list_get_number.md)
  : Returns the number at the specified position in list
- [`gee_list_get_string()`](https://cidree.github.io/gee4r/reference/gee_list_get_string.md)
  : Returns the string at the specified position in list
- [`gee_list_index_of()`](https://cidree.github.io/gee4r/reference/gee_list_index_of.md)
  : Returns the position of the first occurrence of element in list, or
  -1 if list does not contain e...
- [`gee_list_index_of_sublist()`](https://cidree.github.io/gee4r/reference/gee_list_index_of_sublist.md)
  : Returns the starting position of the first occurrence of target
  within list, or -1 if there is no...
- [`gee_list_insert()`](https://cidree.github.io/gee4r/reference/gee_list_insert.md)
  : Inserts element at the specified position in list
- [`gee_list_iterate()`](https://cidree.github.io/gee4r/reference/gee_list_iterate.md)
  : Iterate an algorithm over a list
- [`gee_list_join()`](https://cidree.github.io/gee4r/reference/gee_list_join.md)
  : Returns a string containing the elements of the list joined together
  with the specified separator...
- [`gee_list_last_index_of_sub_list()`](https://cidree.github.io/gee4r/reference/gee_list_last_index_of_sub_list.md)
  : Returns the starting position of the last occurrence of target
  within list, or -1 if there is no ...
- [`gee_list_length()`](https://cidree.github.io/gee4r/reference/gee_list_length.md)
  : Returns the number of elements in list
- [`gee_list_map()`](https://cidree.github.io/gee4r/reference/gee_list_map.md)
  : Map an algorithm over a list
- [`gee_list_reduce()`](https://cidree.github.io/gee4r/reference/gee_list_reduce.md)
  : Apply a reducer to a list
- [`gee_list_remove()`](https://cidree.github.io/gee4r/reference/gee_list_remove.md)
  : Removes the first occurrence of the specified element from list, if
  it is present
- [`gee_list_remove_all()`](https://cidree.github.io/gee4r/reference/gee_list_remove_all.md)
  : Removes from list all of the elements that are contained in other
  list
- [`gee_list_repeat()`](https://cidree.github.io/gee4r/reference/gee_list_repeat.md)
  : Returns a new list containing value repeated count times
- [`gee_list_replace()`](https://cidree.github.io/gee4r/reference/gee_list_replace.md)
  : Replaces the first occurrence of oldval in list with newval
- [`gee_list_replace_all()`](https://cidree.github.io/gee4r/reference/gee_list_replace_all.md)
  : Replaces all occurrences of oldval in list with newval
- [`gee_list_reverse()`](https://cidree.github.io/gee4r/reference/gee_list_reverse.md)
  : Reverses the order of the elements in list
- [`gee_list_rotate()`](https://cidree.github.io/gee4r/reference/gee_list_rotate.md)
  : Rotates the elements of the list by the specified distance
- [`gee_list_sequence()`](https://cidree.github.io/gee4r/reference/gee_list_sequence.md)
  : Generate a sequence of numbers from start to end (inclusive) in
  increments of step, or in count e...
- [`gee_list_set()`](https://cidree.github.io/gee4r/reference/gee_list_set.md)
  : Replaces the value at the specified position in list with element
- [`gee_list_shuffle()`](https://cidree.github.io/gee4r/reference/gee_list_shuffle.md)
  : Randomly permute the specified list
- [`gee_list_size()`](https://cidree.github.io/gee4r/reference/gee_list_size.md)
  : Returns the number of elements in list
- [`gee_list_slice()`](https://cidree.github.io/gee4r/reference/gee_list_slice.md)
  : Returns a portion of list between the start index, inclusive, and
  end index, exclusive
- [`gee_list_sort()`](https://cidree.github.io/gee4r/reference/gee_list_sort.md)
  : Sorts the list into ascending order
- [`gee_list_splice()`](https://cidree.github.io/gee4r/reference/gee_list_splice.md)
  : Starting at the start index, removes count elements from list and
  inserts the contents of other a...
- [`gee_list_swap()`](https://cidree.github.io/gee4r/reference/gee_list_swap.md)
  : Swaps the elements at the specified positions
- [`gee_list_unzip()`](https://cidree.github.io/gee4r/reference/gee_list_unzip.md)
  : Transposes a list of lists, extracting the first element of each
  inner list into one list, the se...
- [`gee_list_zip()`](https://cidree.github.io/gee4r/reference/gee_list_zip.md)
  : Pairs the elements of two lists to create a list of two-element
  lists
- [`gee_dictionary_combine()`](https://cidree.github.io/gee4r/reference/gee_dictionary_combine.md)
  : Combines two dictionaries
- [`gee_dictionary_contains()`](https://cidree.github.io/gee4r/reference/gee_dictionary_contains.md)
  : Returns true if the dictionary contains the given key
- [`gee_dictionary_from_lists()`](https://cidree.github.io/gee4r/reference/gee_dictionary_from_lists.md)
  : Construct a dictionary from two parallel lists of keys and values
- [`gee_dictionary_get()`](https://cidree.github.io/gee4r/reference/gee_dictionary_get.md)
  : Extracts a named value from a dictionary
- [`gee_dictionary_get_array()`](https://cidree.github.io/gee4r/reference/gee_dictionary_get_array.md)
  : Extracts a named array value from a dictionary
- [`gee_dictionary_get_geometry()`](https://cidree.github.io/gee4r/reference/gee_dictionary_get_geometry.md)
  : Extracts a named geometry value from a dictionary
- [`gee_dictionary_get_number()`](https://cidree.github.io/gee4r/reference/gee_dictionary_get_number.md)
  : Extracts a named number value from a dictionary
- [`gee_dictionary_get_string()`](https://cidree.github.io/gee4r/reference/gee_dictionary_get_string.md)
  : Extracts a named string value from a dictionary
- [`gee_dictionary_keys()`](https://cidree.github.io/gee4r/reference/gee_dictionary_keys.md)
  : Retrieve the keys of a dictionary as a list
- [`gee_dictionary_map()`](https://cidree.github.io/gee4r/reference/gee_dictionary_map.md)
  : Map an algorithm over a dictionary
- [`gee_dictionary_remove()`](https://cidree.github.io/gee4r/reference/gee_dictionary_remove.md)
  : Returns a dictionary with the specified keys removed
- [`gee_dictionary_rename()`](https://cidree.github.io/gee4r/reference/gee_dictionary_rename.md)
  : Rename elements in a dictionary
- [`gee_dictionary_select()`](https://cidree.github.io/gee4r/reference/gee_dictionary_select.md)
  : Returns a dictionary with only the specified keys
- [`gee_dictionary_set()`](https://cidree.github.io/gee4r/reference/gee_dictionary_set.md)
  : Set a value in a dictionary
- [`gee_dictionary_size()`](https://cidree.github.io/gee4r/reference/gee_dictionary_size.md)
  : Returns the number of entries in a dictionary
- [`gee_dictionary_to_array()`](https://cidree.github.io/gee4r/reference/gee_dictionary_to_array.md)
  : Returns numeric values of a dictionary as an array
- [`gee_dictionary_to_image()`](https://cidree.github.io/gee4r/reference/gee_dictionary_to_image.md)
  : Creates an image of constants from values in a dictionary
- [`gee_dictionary_values()`](https://cidree.github.io/gee4r/reference/gee_dictionary_values.md)
  : Returns the values of a dictionary as a list
- [`gee_date_advance()`](https://cidree.github.io/gee4r/reference/gee_date_advance.md)
  : Create a new Date by adding the specified units to the given Date
- [`gee_date_difference()`](https://cidree.github.io/gee4r/reference/gee_date_difference.md)
  : Returns the difference between two Dates in the specified units; the
  result is floating-point and...
- [`gee_date_format()`](https://cidree.github.io/gee4r/reference/gee_date_format.md)
  : Convert a date to string
- [`gee_date_from_ymd()`](https://cidree.github.io/gee4r/reference/gee_date_from_ymd.md)
  : Returns a Date given year, month, day
- [`gee_date_get()`](https://cidree.github.io/gee4r/reference/gee_date_get.md)
  : Returns the specified unit of this date
- [`gee_date_get_fraction()`](https://cidree.github.io/gee4r/reference/gee_date_get_fraction.md)
  : Returns this date's elapsed fraction of the specified unit (between
  0 and 1)
- [`gee_date_get_range()`](https://cidree.github.io/gee4r/reference/gee_date_get_range.md)
  : Returns a DateRange covering the unit of the specified type that
  contains this date, e.g., Date('...
- [`gee_date_get_relative()`](https://cidree.github.io/gee4r/reference/gee_date_get_relative.md)
  : Returns the specified (0-based) unit of this date relative to a
  larger unit, e.g., getRelative('d...
- [`gee_date_millis()`](https://cidree.github.io/gee4r/reference/gee_date_millis.md)
  : The number of milliseconds since 1970-01-01T00:00:00Z
- [`gee_date_parse()`](https://cidree.github.io/gee4r/reference/gee_date_parse.md)
  : Parse a date string, given a string describing its format
- [`gee_date_unit_ratio()`](https://cidree.github.io/gee4r/reference/gee_date_unit_ratio.md)
  : Returns the ratio of the length of one unit to the length of
  another, e.g., unitRatio('day', 'min...
- [`gee_date_update()`](https://cidree.github.io/gee4r/reference/gee_date_update.md)
  : Create a new Date by setting one or more of the units of the given
  Date to a new value
- [`gee_date_range_contains()`](https://cidree.github.io/gee4r/reference/gee_date_range_contains.md)
  : Returns true if the given Date or DateRange is within this DateRange
- [`gee_date_range_end()`](https://cidree.github.io/gee4r/reference/gee_date_range_end.md)
  : Returns the (exclusive) end of this DateRange
- [`gee_date_range_intersection()`](https://cidree.github.io/gee4r/reference/gee_date_range_intersection.md)
  : Returns a DateRange that contains all points in the intersection of
  this DateRange and another
- [`gee_date_range_intersects()`](https://cidree.github.io/gee4r/reference/gee_date_range_intersects.md)
  : Returns true if the given DateRange has at least one point in common
  with this DateRange
- [`gee_date_range_is_empty()`](https://cidree.github.io/gee4r/reference/gee_date_range_is_empty.md)
  : Returns true if this DateRange contains no dates (i.e
- [`gee_date_range_is_unbounded()`](https://cidree.github.io/gee4r/reference/gee_date_range_is_unbounded.md)
  : Returns true if this DateRange contains all dates
- [`gee_date_range_start()`](https://cidree.github.io/gee4r/reference/gee_date_range_start.md)
  : Returns the (inclusive) start of this DateRange
- [`gee_date_range_unbounded()`](https://cidree.github.io/gee4r/reference/gee_date_range_unbounded.md)
  : Returns a DateRange that includes all possible dates
- [`gee_date_range_union()`](https://cidree.github.io/gee4r/reference/gee_date_range_union.md)
  : Returns a DateRange that contains all points in the union of this
  DateRange and another

## Array algorithms

- [`gee_array_abs()`](https://cidree.github.io/gee4r/reference/gee_array_abs.md)
  : On an element-wise basis, computes the absolute value of the input
- [`gee_array_accum()`](https://cidree.github.io/gee4r/reference/gee_array_accum.md)
  : Accumulates elements of an array along the given axis, by setting
  each element of the result to t...
- [`gee_array_acos()`](https://cidree.github.io/gee4r/reference/gee_array_acos.md)
  : On an element-wise basis, computes the arccosine in radians of the
  input
- [`gee_array_add()`](https://cidree.github.io/gee4r/reference/gee_array_add.md)
  : On an element-wise basis, adds the first value to the second
- [`gee_array_and()`](https://cidree.github.io/gee4r/reference/gee_array_and.md)
  : On an element-wise basis, returns 1 if and only if both values are
  non-zero
- [`gee_array_argmax()`](https://cidree.github.io/gee4r/reference/gee_array_argmax.md)
  : Returns the position, as a list of indices in each array axis, of
  the maximum value in an array, ...
- [`gee_array_asin()`](https://cidree.github.io/gee4r/reference/gee_array_asin.md)
  : On an element-wise basis, computes the arcsine in radians of the
  input
- [`gee_array_atan()`](https://cidree.github.io/gee4r/reference/gee_array_atan.md)
  : On an element-wise basis, computes the arctangent in radians of the
  input
- [`gee_array_atan2()`](https://cidree.github.io/gee4r/reference/gee_array_atan2.md)
  : On an element-wise basis, calculates the angle formed by the 2D
  vector \[x, y\]
- [`gee_array_bit_count()`](https://cidree.github.io/gee4r/reference/gee_array_bit_count.md)
  : On an element-wise basis, calculates the number of one-bits in the
  64-bit two's complement binary...
- [`gee_array_bits_to_array()`](https://cidree.github.io/gee4r/reference/gee_array_bits_to_array.md)
  : Converts the bits of an integer to an Array
- [`gee_array_bitwise_and()`](https://cidree.github.io/gee4r/reference/gee_array_bitwise_and.md)
  : On an element-wise basis, calculates the bitwise AND of the input
  values
- [`gee_array_bitwise_not()`](https://cidree.github.io/gee4r/reference/gee_array_bitwise_not.md)
  : On an element-wise basis, calculates the bitwise NOT of the input,
  in the smallest signed integer...
- [`gee_array_bitwise_or()`](https://cidree.github.io/gee4r/reference/gee_array_bitwise_or.md)
  : On an element-wise basis, calculates the bitwise OR of the input
  values
- [`gee_array_bitwise_xor()`](https://cidree.github.io/gee4r/reference/gee_array_bitwise_xor.md)
  : On an element-wise basis, calculates the bitwise XOR of the input
  values
- [`gee_array_byte()`](https://cidree.github.io/gee4r/reference/gee_array_byte.md)
  : On an element-wise basis, casts the input value to an unsigned 8-bit
  integer
- [`gee_array_cat()`](https://cidree.github.io/gee4r/reference/gee_array_cat.md)
  : Concatenates multiple arrays into a single array along the given
  axis
- [`gee_array_cbrt()`](https://cidree.github.io/gee4r/reference/gee_array_cbrt.md)
  : On an element-wise basis, computes the cube root of the input
- [`gee_array_ceil()`](https://cidree.github.io/gee4r/reference/gee_array_ceil.md)
  : On an element-wise basis, computes the smallest integer greater than
  or equal to the input
- [`gee_array_cos()`](https://cidree.github.io/gee4r/reference/gee_array_cos.md)
  : On an element-wise basis, computes the cosine of the input in
  radians
- [`gee_array_cosh()`](https://cidree.github.io/gee4r/reference/gee_array_cosh.md)
  : On an element-wise basis, computes the hyperbolic cosine of the
  input
- [`gee_array_cut()`](https://cidree.github.io/gee4r/reference/gee_array_cut.md)
  : Cut an array along one or more axes
- [`gee_array_digamma()`](https://cidree.github.io/gee4r/reference/gee_array_digamma.md)
  : On an element-wise basis, computes the digamma function of the input
- [`gee_array_divide()`](https://cidree.github.io/gee4r/reference/gee_array_divide.md)
  : On an element-wise basis, divides the first value by the second,
  returning 0 for division by 0
- [`gee_array_dot_product()`](https://cidree.github.io/gee4r/reference/gee_array_dot_product.md)
  : Compute the dot product between two 1-D arrays
- [`gee_array_double()`](https://cidree.github.io/gee4r/reference/gee_array_double.md)
  : On an element-wise basis, casts the input value to a 64-bit float
- [`gee_array_eigen()`](https://cidree.github.io/gee4r/reference/gee_array_eigen.md)
  : Computes the real eigenvectors and eigenvalues of a square 2D array
  of A rows and A columns
- [`gee_array_eq()`](https://cidree.github.io/gee4r/reference/gee_array_eq.md)
  : On an element-wise basis, returns 1 if and only if the first value
  is equal to the second
- [`gee_array_erf()`](https://cidree.github.io/gee4r/reference/gee_array_erf.md)
  : On an element-wise basis, computes the error function of the input
- [`gee_array_erf_inv()`](https://cidree.github.io/gee4r/reference/gee_array_erf_inv.md)
  : On an element-wise basis, computes the inverse error function of the
  input
- [`gee_array_erfc()`](https://cidree.github.io/gee4r/reference/gee_array_erfc.md)
  : On an element-wise basis, computes the complementary error function
  of the input
- [`gee_array_erfc_inv()`](https://cidree.github.io/gee4r/reference/gee_array_erfc_inv.md)
  : On an element-wise basis, computes the inverse complementary error
  function of the input
- [`gee_array_exp()`](https://cidree.github.io/gee4r/reference/gee_array_exp.md)
  : On an element-wise basis, computes the Euler's number e raised to
  the power of the input
- [`gee_array_first()`](https://cidree.github.io/gee4r/reference/gee_array_first.md)
  : On an element-wise basis, selects the value of the first value
- [`gee_array_first_non_zero()`](https://cidree.github.io/gee4r/reference/gee_array_first_non_zero.md)
  : On an element-wise basis, selects the first value if it is non-zero,
  and the second value otherwise
- [`gee_array_float()`](https://cidree.github.io/gee4r/reference/gee_array_float.md)
  : On an element-wise basis, casts the input value to a 32-bit float
- [`gee_array_floor()`](https://cidree.github.io/gee4r/reference/gee_array_floor.md)
  : On an element-wise basis, computes the largest integer less than or
  equal to the input
- [`gee_array_gamma()`](https://cidree.github.io/gee4r/reference/gee_array_gamma.md)
  : On an element-wise basis, computes the gamma function of the input
- [`gee_array_gammainc()`](https://cidree.github.io/gee4r/reference/gee_array_gammainc.md)
  : On an element-wise basis, calculates the regularized lower
  incomplete Gamma function gamma(x,a)
- [`gee_array_get()`](https://cidree.github.io/gee4r/reference/gee_array_get.md)
  : Extracts the value at the given position from the input array
- [`gee_array_gt()`](https://cidree.github.io/gee4r/reference/gee_array_gt.md)
  : On an element-wise basis, returns 1 if and only if the first value
  is greater than the second
- [`gee_array_gte()`](https://cidree.github.io/gee4r/reference/gee_array_gte.md)
  : On an element-wise basis, returns 1 if and only if the first value
  is greater than or equal to th...
- [`gee_array_hypot()`](https://cidree.github.io/gee4r/reference/gee_array_hypot.md)
  : On an element-wise basis, calculates the magnitude of the 2D vector
  \[x, y\]
- [`gee_array_identity()`](https://cidree.github.io/gee4r/reference/gee_array_identity.md)
  : Creates a 2D identity matrix of the given size
- [`gee_array_int()`](https://cidree.github.io/gee4r/reference/gee_array_int.md)
  : On an element-wise basis, casts the input value to a signed 32-bit
  integer
- [`gee_array_int16()`](https://cidree.github.io/gee4r/reference/gee_array_int16.md)
  : On an element-wise basis, casts the input value to a signed 16-bit
  integer
- [`gee_array_int32()`](https://cidree.github.io/gee4r/reference/gee_array_int32.md)
  : On an element-wise basis, casts the input value to a signed 32-bit
  integer
- [`gee_array_int64()`](https://cidree.github.io/gee4r/reference/gee_array_int64.md)
  : On an element-wise basis, casts the input value to a signed 64-bit
  integer
- [`gee_array_int8()`](https://cidree.github.io/gee4r/reference/gee_array_int8.md)
  : On an element-wise basis, casts the input value to a signed 8-bit
  integer
- [`gee_array_lanczos()`](https://cidree.github.io/gee4r/reference/gee_array_lanczos.md)
  : On an element-wise basis, computes the Lanczos approximation of the
  input
- [`gee_array_left_shift()`](https://cidree.github.io/gee4r/reference/gee_array_left_shift.md)
  : On an element-wise basis, calculates the left shift of the \`left\`
  bits
- [`gee_array_length()`](https://cidree.github.io/gee4r/reference/gee_array_length.md)
  : Returns a 1-D ee.Array containing the length of each dimension of
  the given ee.Array
- [`gee_array_log()`](https://cidree.github.io/gee4r/reference/gee_array_log.md)
  : On an element-wise basis, computes the natural logarithm of the
  input
- [`gee_array_log10()`](https://cidree.github.io/gee4r/reference/gee_array_log10.md)
  : On an element-wise basis, computes the base-10 logarithm of the
  input
- [`gee_array_long()`](https://cidree.github.io/gee4r/reference/gee_array_long.md)
  : On an element-wise basis, casts the input value to a signed 64-bit
  integer
- [`gee_array_lt()`](https://cidree.github.io/gee4r/reference/gee_array_lt.md)
  : On an element-wise basis, returns 1 if and only if the first value
  is less than the second
- [`gee_array_lte()`](https://cidree.github.io/gee4r/reference/gee_array_lte.md)
  : On an element-wise basis, returns 1 if and only if the first value
  is less than or equal to the s...
- [`gee_array_mask()`](https://cidree.github.io/gee4r/reference/gee_array_mask.md)
  : Creates a subarray by slicing out each position in an input array
  that is parallel to a non-zero ...
- [`gee_array_matrix_cholesky_decomposition()`](https://cidree.github.io/gee4r/reference/gee_array_matrix_cholesky_decomposition.md)
  : Calculates the Cholesky decomposition of a matrix
- [`gee_array_matrix_determinant()`](https://cidree.github.io/gee4r/reference/gee_array_matrix_determinant.md)
  : Computes the determinant of the matrix
- [`gee_array_matrix_diagonal()`](https://cidree.github.io/gee4r/reference/gee_array_matrix_diagonal.md)
  : Computes the diagonal of the matrix in a single column
- [`gee_array_matrix_fnorm()`](https://cidree.github.io/gee4r/reference/gee_array_matrix_fnorm.md)
  : Computes the Frobenius norm of the matrix
- [`gee_array_matrix_inverse()`](https://cidree.github.io/gee4r/reference/gee_array_matrix_inverse.md)
  : Computes the inverse of the matrix
- [`gee_array_matrix_lu_decomposition()`](https://cidree.github.io/gee4r/reference/gee_array_matrix_lu_decomposition.md)
  : Calculates the LU matrix decomposition such that P \* input=L \* U,
  where L is lower triangular (wi...
- [`gee_array_matrix_multiply()`](https://cidree.github.io/gee4r/reference/gee_array_matrix_multiply.md)
  : Returns the matrix multiplication A \* B
- [`gee_array_matrix_pseudo_inverse()`](https://cidree.github.io/gee4r/reference/gee_array_matrix_pseudo_inverse.md)
  : Computes the Moore-Penrose pseudoinverse of the matrix
- [`gee_array_matrix_qr_decomposition()`](https://cidree.github.io/gee4r/reference/gee_array_matrix_qr_decomposition.md)
  : Calculates the QR-decomposition of a matrix into two matrices Q and
  R such that input = QR, where...
- [`gee_array_matrix_singular_value_decomposition()`](https://cidree.github.io/gee4r/reference/gee_array_matrix_singular_value_decomposition.md)
  : Calculates the Singular Value Decomposition of the input matrix into
  U \* S \* V', such that U and ...
- [`gee_array_matrix_solve()`](https://cidree.github.io/gee4r/reference/gee_array_matrix_solve.md)
  : Solves for x in the matrix equation A \* x = B, finding a
  least-squares solution if A is overdeter...
- [`gee_array_matrix_to_diag()`](https://cidree.github.io/gee4r/reference/gee_array_matrix_to_diag.md)
  : Computes a square diagonal matrix from a single column matrix
- [`gee_array_matrix_trace()`](https://cidree.github.io/gee4r/reference/gee_array_matrix_trace.md)
  : Computes the trace of the matrix
- [`gee_array_matrix_transpose()`](https://cidree.github.io/gee4r/reference/gee_array_matrix_transpose.md)
  : Transposes two dimensions of an array
- [`gee_array_max()`](https://cidree.github.io/gee4r/reference/gee_array_max.md)
  : On an element-wise basis, selects the maximum of the first and
  second values
- [`gee_array_min()`](https://cidree.github.io/gee4r/reference/gee_array_min.md)
  : On an element-wise basis, selects the minimum of the first and
  second values
- [`gee_array_mod()`](https://cidree.github.io/gee4r/reference/gee_array_mod.md)
  : On an element-wise basis, calculates the remainder of the first
  value divided by the second
- [`gee_array_multiply()`](https://cidree.github.io/gee4r/reference/gee_array_multiply.md)
  : On an element-wise basis, multiplies the first value by the second
- [`gee_array_neq()`](https://cidree.github.io/gee4r/reference/gee_array_neq.md)
  : On an element-wise basis, returns 1 if and only if the first value
  is not equal to the second
- [`gee_array_not()`](https://cidree.github.io/gee4r/reference/gee_array_not.md)
  : On an element-wise basis, returns 0 if the input is non-zero, and 1
  otherwise
- [`gee_array_or()`](https://cidree.github.io/gee4r/reference/gee_array_or.md)
  : On an element-wise basis, returns 1 if and only if either input
  value is non-zero
- [`gee_array_pad()`](https://cidree.github.io/gee4r/reference/gee_array_pad.md)
  : Pad an array to a given length
- [`gee_array_pow()`](https://cidree.github.io/gee4r/reference/gee_array_pow.md)
  : On an element-wise basis, raises the first value to the power of the
  second
- [`gee_array_project()`](https://cidree.github.io/gee4r/reference/gee_array_project.md)
  : Projects an array to a lower dimensional space by specifying the
  axes to retain
- [`gee_array_reduce()`](https://cidree.github.io/gee4r/reference/gee_array_reduce.md)
  : Apply a reducer to an array by collapsing all the input values along
  each specified axis into a s...
- [`gee_array_repeat()`](https://cidree.github.io/gee4r/reference/gee_array_repeat.md)
  : Repeats the array along the given axis
- [`gee_array_reshape()`](https://cidree.github.io/gee4r/reference/gee_array_reshape.md)
  : Reshapes an array to a new list of dimension lengths
- [`gee_array_right_shift()`](https://cidree.github.io/gee4r/reference/gee_array_right_shift.md)
  : On an element-wise basis, calculates the signed right shift of the
  \`left\` value by \`right\` bits
- [`gee_array_round()`](https://cidree.github.io/gee4r/reference/gee_array_round.md)
  : On an element-wise basis, computes the integer nearest to the input
- [`gee_array_short()`](https://cidree.github.io/gee4r/reference/gee_array_short.md)
  : On an element-wise basis, casts the input value to a signed 16-bit
  integer
- [`gee_array_signum()`](https://cidree.github.io/gee4r/reference/gee_array_signum.md)
  : On an element-wise basis, computes the signum function (sign) of the
  input; 0 if the input is 0, ...
- [`gee_array_sin()`](https://cidree.github.io/gee4r/reference/gee_array_sin.md)
  : On an element-wise basis, computes the sine of the input in radians
- [`gee_array_sinh()`](https://cidree.github.io/gee4r/reference/gee_array_sinh.md)
  : On an element-wise basis, computes the hyperbolic sine of the input
- [`gee_array_slice()`](https://cidree.github.io/gee4r/reference/gee_array_slice.md)
  : Creates a subarray by slicing out each position along the given axis
  from the 'start' (inclusive)...
- [`gee_array_sort()`](https://cidree.github.io/gee4r/reference/gee_array_sort.md)
  : Sorts elements of the array along one axis
- [`gee_array_sqrt()`](https://cidree.github.io/gee4r/reference/gee_array_sqrt.md)
  : On an element-wise basis, computes the square root of the input
- [`gee_array_subtract()`](https://cidree.github.io/gee4r/reference/gee_array_subtract.md)
  : On an element-wise basis, subtracts the second value from the first
- [`gee_array_tan()`](https://cidree.github.io/gee4r/reference/gee_array_tan.md)
  : On an element-wise basis, computes the tangent of the input in
  radians
- [`gee_array_tanh()`](https://cidree.github.io/gee4r/reference/gee_array_tanh.md)
  : On an element-wise basis, computes the hyperbolic tangent of the
  input
- [`gee_array_to_byte()`](https://cidree.github.io/gee4r/reference/gee_array_to_byte.md)
  : On an element-wise basis, casts the input value to an unsigned 8-bit
  integer
- [`gee_array_to_double()`](https://cidree.github.io/gee4r/reference/gee_array_to_double.md)
  : On an element-wise basis, casts the input value to a 64-bit float
- [`gee_array_to_float()`](https://cidree.github.io/gee4r/reference/gee_array_to_float.md)
  : On an element-wise basis, casts the input value to a 32-bit float
- [`gee_array_to_int()`](https://cidree.github.io/gee4r/reference/gee_array_to_int.md)
  : On an element-wise basis, casts the input value to a signed 32-bit
  integer
- [`gee_array_to_int16()`](https://cidree.github.io/gee4r/reference/gee_array_to_int16.md)
  : On an element-wise basis, casts the input value to a signed 16-bit
  integer
- [`gee_array_to_int32()`](https://cidree.github.io/gee4r/reference/gee_array_to_int32.md)
  : On an element-wise basis, casts the input value to a signed 32-bit
  integer
- [`gee_array_to_int64()`](https://cidree.github.io/gee4r/reference/gee_array_to_int64.md)
  : On an element-wise basis, casts the input value to a signed 64-bit
  integer
- [`gee_array_to_int8()`](https://cidree.github.io/gee4r/reference/gee_array_to_int8.md)
  : On an element-wise basis, casts the input value to a signed 8-bit
  integer
- [`gee_array_to_list()`](https://cidree.github.io/gee4r/reference/gee_array_to_list.md)
  : Turns an Array into a list of lists of numbers
- [`gee_array_to_long()`](https://cidree.github.io/gee4r/reference/gee_array_to_long.md)
  : On an element-wise basis, casts the input value to a signed 64-bit
  integer
- [`gee_array_to_short()`](https://cidree.github.io/gee4r/reference/gee_array_to_short.md)
  : On an element-wise basis, casts the input value to a signed 16-bit
  integer
- [`gee_array_to_uint16()`](https://cidree.github.io/gee4r/reference/gee_array_to_uint16.md)
  : On an element-wise basis, casts the input value to an unsigned
  16-bit integer
- [`gee_array_to_uint32()`](https://cidree.github.io/gee4r/reference/gee_array_to_uint32.md)
  : On an element-wise basis, casts the input value to an unsigned
  32-bit integer
- [`gee_array_to_uint8()`](https://cidree.github.io/gee4r/reference/gee_array_to_uint8.md)
  : On an element-wise basis, casts the input value to an unsigned 8-bit
  integer
- [`gee_array_transpose()`](https://cidree.github.io/gee4r/reference/gee_array_transpose.md)
  : Transposes two dimensions of an array
- [`gee_array_trigamma()`](https://cidree.github.io/gee4r/reference/gee_array_trigamma.md)
  : On an element-wise basis, computes the trigamma function of the
  input
- [`gee_array_uint16()`](https://cidree.github.io/gee4r/reference/gee_array_uint16.md)
  : On an element-wise basis, casts the input value to an unsigned
  16-bit integer
- [`gee_array_uint32()`](https://cidree.github.io/gee4r/reference/gee_array_uint32.md)
  : On an element-wise basis, casts the input value to an unsigned
  32-bit integer
- [`gee_array_uint8()`](https://cidree.github.io/gee4r/reference/gee_array_uint8.md)
  : On an element-wise basis, casts the input value to an unsigned 8-bit
  integer

## Classifier, Clusterer and Model algorithms

- [`gee_classifier_amnh_maxent()`](https://cidree.github.io/gee4r/reference/gee_classifier_amnh_maxent.md)
  : Creates a Maximum Entropy classifier
- [`gee_classifier_confusion_matrix()`](https://cidree.github.io/gee4r/reference/gee_classifier_confusion_matrix.md)
  : Computes a 2D confusion matrix for a classifier based on its
  training data (e.g., resubstitution ...
- [`gee_classifier_decision_tree()`](https://cidree.github.io/gee4r/reference/gee_classifier_decision_tree.md)
  : Creates a classifier that applies the given decision tree
- [`gee_classifier_decision_tree_ensemble()`](https://cidree.github.io/gee4r/reference/gee_classifier_decision_tree_ensemble.md)
  : Creates a classifier that applies the given decision trees
- [`gee_classifier_explain()`](https://cidree.github.io/gee4r/reference/gee_classifier_explain.md)
  : Describe the results of a trained classifier
- [`gee_classifier_libsvm()`](https://cidree.github.io/gee4r/reference/gee_classifier_libsvm.md)
  : Creates an empty Support Vector Machine classifier
- [`gee_classifier_load()`](https://cidree.github.io/gee4r/reference/gee_classifier_load.md)
  : Creates a Classifier
- [`gee_classifier_minimum_distance()`](https://cidree.github.io/gee4r/reference/gee_classifier_minimum_distance.md)
  : Creates a minimum distance classifier for the given distance metric
- [`gee_classifier_mode()`](https://cidree.github.io/gee4r/reference/gee_classifier_mode.md)
  : Returns the classifier mode: \`CLASSIFICATION\`, \`REGRESSION\`,
  \`PROBABILITY\`, \`MULTIPROBABILITY\`, \`...
- [`gee_classifier_schema()`](https://cidree.github.io/gee4r/reference/gee_classifier_schema.md)
  : Returns the names of the inputs used by this classifier or null if
  this classifier has not had an...
- [`gee_classifier_set_output_mode()`](https://cidree.github.io/gee4r/reference/gee_classifier_set_output_mode.md)
  : Sets a classifier's output format
- [`gee_classifier_smile_cart()`](https://cidree.github.io/gee4r/reference/gee_classifier_smile_cart.md)
  : Creates an empty CART classifier
- [`gee_classifier_smile_gradient_tree_boost()`](https://cidree.github.io/gee4r/reference/gee_classifier_smile_gradient_tree_boost.md)
  : Creates an empty Gradient Tree Boost classifier
- [`gee_classifier_smile_knn()`](https://cidree.github.io/gee4r/reference/gee_classifier_smile_knn.md)
  : Creates an empty k-NN classifier
- [`gee_classifier_smile_naive_bayes()`](https://cidree.github.io/gee4r/reference/gee_classifier_smile_naive_bayes.md)
  : Creates an empty Naive Bayes classifier
- [`gee_classifier_smile_random_forest()`](https://cidree.github.io/gee4r/reference/gee_classifier_smile_random_forest.md)
  : Creates an empty Random Forest classifier
- [`gee_classifier_spectral_region()`](https://cidree.github.io/gee4r/reference/gee_classifier_spectral_region.md)
  : Creates a classifier that tests if its inputs lie within a polygon
  defined by a set of coordinate...
- [`gee_classifier_train()`](https://cidree.github.io/gee4r/reference/gee_classifier_train.md)
  : Trains the classifier on a collection of features, using the
  specified numeric properties of each...
- [`gee_clusterer_schema()`](https://cidree.github.io/gee4r/reference/gee_clusterer_schema.md)
  : Returns the names of the inputs used by this Clusterer, or null if
  this Clusterer has not had any...
- [`gee_clusterer_train()`](https://cidree.github.io/gee4r/reference/gee_clusterer_train.md)
  : Trains the Clusterer on a collection of features using the specified
  numeric properties of each f...
- [`gee_clusterer_weka_cascade_k_means()`](https://cidree.github.io/gee4r/reference/gee_clusterer_weka_cascade_k_means.md)
  : Cascade simple k-means selects the best k according to the
  Calinski-Harabasz criterion
- [`gee_clusterer_weka_cobweb()`](https://cidree.github.io/gee4r/reference/gee_clusterer_weka_cobweb.md)
  : Implementation of the Cobweb clustering algorithm
- [`gee_clusterer_weka_k_means()`](https://cidree.github.io/gee4r/reference/gee_clusterer_weka_k_means.md)
  : Cluster data using the k-means algorithm
- [`gee_clusterer_weka_lvq()`](https://cidree.github.io/gee4r/reference/gee_clusterer_weka_lvq.md)
  : A Clusterer that implements the Learning Vector Quantization
  algorithm
- [`gee_clusterer_weka_x_means()`](https://cidree.github.io/gee4r/reference/gee_clusterer_weka_x_means.md)
  : X-Means is K-Means with an efficient estimation of the number of
  clusters
- [`gee_confusion_matrix_accuracy()`](https://cidree.github.io/gee4r/reference/gee_confusion_matrix_accuracy.md)
  : Computes the overall accuracy of a confusion matrix defined as
  correct / total
- [`gee_confusion_matrix_array()`](https://cidree.github.io/gee4r/reference/gee_confusion_matrix_array.md)
  : Returns a confusion matrix as an Array
- [`gee_confusion_matrix_consumers_accuracy()`](https://cidree.github.io/gee4r/reference/gee_confusion_matrix_consumers_accuracy.md)
  : Computes the consumer's accuracy (reliability) of a confusion matrix
  defined as (correct / total)...
- [`gee_confusion_matrix_fscore()`](https://cidree.github.io/gee4r/reference/gee_confusion_matrix_fscore.md)
  : Computes the Fbeta-score for the confusion matrix
- [`gee_confusion_matrix_kappa()`](https://cidree.github.io/gee4r/reference/gee_confusion_matrix_kappa.md)
  : Computes the Kappa statistic for the confusion matrix
- [`gee_confusion_matrix_order()`](https://cidree.github.io/gee4r/reference/gee_confusion_matrix_order.md)
  : Returns the name and order of the rows and columns of the matrix
- [`gee_confusion_matrix_producers_accuracy()`](https://cidree.github.io/gee4r/reference/gee_confusion_matrix_producers_accuracy.md)
  : Computes the producer's accuracy of a confusion matrix defined as
  (correct / total) for each column
- [`gee_model_from_ai_platform_predictor()`](https://cidree.github.io/gee4r/reference/gee_model_from_ai_platform_predictor.md)
  : Returns an ee.Model from a description of an AI Platform prediction
  model
- [`gee_model_from_vertex_ai()`](https://cidree.github.io/gee4r/reference/gee_model_from_vertex_ai.md)
  : Returns an ee.Model from a description of a Vertex AI model endpoint
- [`gee_model_predict_image()`](https://cidree.github.io/gee4r/reference/gee_model_predict_image.md)
  : Make predictions from pixel tiles of an image
- [`gee_model_predict_properties()`](https://cidree.github.io/gee4r/reference/gee_model_predict_properties.md)
  : Make predictions for each feature in a collection

## Other algorithms

- [`gee_kernel_add()`](https://cidree.github.io/gee4r/reference/gee_kernel_add.md)
  : Adds two kernels (pointwise) after aligning their centers
- [`gee_kernel_chebyshev()`](https://cidree.github.io/gee4r/reference/gee_kernel_chebyshev.md)
  : Generates a distance kernel based on Chebyshev distance (greatest
  distance along any dimension)
- [`gee_kernel_circle()`](https://cidree.github.io/gee4r/reference/gee_kernel_circle.md)
  : Generates a circle-shaped boolean kernel
- [`gee_kernel_compass()`](https://cidree.github.io/gee4r/reference/gee_kernel_compass.md)
  : Generates a 3x3 Prewitt's Compass edge-detection kernel
- [`gee_kernel_cross()`](https://cidree.github.io/gee4r/reference/gee_kernel_cross.md)
  : Generates a cross-shaped boolean kernel
- [`gee_kernel_diamond()`](https://cidree.github.io/gee4r/reference/gee_kernel_diamond.md)
  : Generates a diamond-shaped boolean kernel
- [`gee_kernel_euclidean()`](https://cidree.github.io/gee4r/reference/gee_kernel_euclidean.md)
  : Generates a distance kernel based on Euclidean (straight-line)
  distance
- [`gee_kernel_fixed()`](https://cidree.github.io/gee4r/reference/gee_kernel_fixed.md)
  : Creates a Kernel
- [`gee_kernel_gaussian()`](https://cidree.github.io/gee4r/reference/gee_kernel_gaussian.md)
  : Generates a Gaussian kernel from a sampled continuous Gaussian
- [`gee_kernel_inverse()`](https://cidree.github.io/gee4r/reference/gee_kernel_inverse.md)
  : Returns a kernel which has each of its weights multiplicatively
  inverted
- [`gee_kernel_kirsch()`](https://cidree.github.io/gee4r/reference/gee_kernel_kirsch.md)
  : Generates a 3x3 Kirsch's Compass edge-detection kernel
- [`gee_kernel_laplacian4()`](https://cidree.github.io/gee4r/reference/gee_kernel_laplacian4.md)
  : Generates a 3x3 Laplacian-4 edge-detection kernel
- [`gee_kernel_laplacian8()`](https://cidree.github.io/gee4r/reference/gee_kernel_laplacian8.md)
  : Generates a 3x3 Laplacian-8 edge-detection kernel
- [`gee_kernel_manhattan()`](https://cidree.github.io/gee4r/reference/gee_kernel_manhattan.md)
  : Generates a distance kernel based on rectilinear (city-block)
  distance
- [`gee_kernel_octagon()`](https://cidree.github.io/gee4r/reference/gee_kernel_octagon.md)
  : Generates an octagon-shaped boolean kernel
- [`gee_kernel_plus()`](https://cidree.github.io/gee4r/reference/gee_kernel_plus.md)
  : Generates a plus-shaped boolean kernel
- [`gee_kernel_prewitt()`](https://cidree.github.io/gee4r/reference/gee_kernel_prewitt.md)
  : Generates a 3x3 Prewitt edge-detection kernel
- [`gee_kernel_rectangle()`](https://cidree.github.io/gee4r/reference/gee_kernel_rectangle.md)
  : Generates a rectangular-shaped kernel
- [`gee_kernel_roberts()`](https://cidree.github.io/gee4r/reference/gee_kernel_roberts.md)
  : Generates a 2x2 Roberts edge-detection kernel
- [`gee_kernel_rotate()`](https://cidree.github.io/gee4r/reference/gee_kernel_rotate.md)
  : Creates a Kernel
- [`gee_kernel_sobel()`](https://cidree.github.io/gee4r/reference/gee_kernel_sobel.md)
  : Generates a 3x3 Sobel edge-detection kernel
- [`gee_kernel_square()`](https://cidree.github.io/gee4r/reference/gee_kernel_square.md)
  : Generates a square-shaped boolean kernel
- [`gee_projection_at_scale()`](https://cidree.github.io/gee4r/reference/gee_projection_at_scale.md)
  : Returns the projection scaled such that its units have the given
  scale in linear meters, as measu...
- [`gee_projection_crs()`](https://cidree.github.io/gee4r/reference/gee_projection_crs.md)
  : Returns the authority code (e.g., 'EPSG:4326') for the base
  coordinate system of this projection,...
- [`gee_projection_nominal_scale()`](https://cidree.github.io/gee4r/reference/gee_projection_nominal_scale.md)
  : Returns the linear scale in meters of the units of this projection,
  as measured at the point of t...
- [`gee_projection_scale()`](https://cidree.github.io/gee4r/reference/gee_projection_scale.md)
  : Returns the projection scaled by the given amount in each axis
- [`gee_projection_transform()`](https://cidree.github.io/gee4r/reference/gee_projection_transform.md)
  : Returns a WKT representation of the transform of this Projection
- [`gee_projection_translate()`](https://cidree.github.io/gee4r/reference/gee_projection_translate.md)
  : Returns the projection translated by the given amount in each axis
- [`gee_projection_wkt()`](https://cidree.github.io/gee4r/reference/gee_projection_wkt.md)
  : Returns a WKT representation of the base coordinate system of this
  Projection
- [`gee_pixel_type_dimensions()`](https://cidree.github.io/gee4r/reference/gee_pixel_type_dimensions.md)
  : Returns the number of dimensions for this type
- [`gee_pixel_type_double()`](https://cidree.github.io/gee4r/reference/gee_pixel_type_double.md)
  : Returns the 64-bit floating point pixel type
- [`gee_pixel_type_float()`](https://cidree.github.io/gee4r/reference/gee_pixel_type_float.md)
  : Returns the 32-bit floating point pixel type
- [`gee_pixel_type_int16()`](https://cidree.github.io/gee4r/reference/gee_pixel_type_int16.md)
  : Returns the 16-bit signed integer pixel type
- [`gee_pixel_type_int32()`](https://cidree.github.io/gee4r/reference/gee_pixel_type_int32.md)
  : Returns the 32-bit signed integer pixel type
- [`gee_pixel_type_int64()`](https://cidree.github.io/gee4r/reference/gee_pixel_type_int64.md)
  : Returns the 64-bit signed integer pixel type
- [`gee_pixel_type_int8()`](https://cidree.github.io/gee4r/reference/gee_pixel_type_int8.md)
  : Returns the 8-bit signed integer pixel type
- [`gee_pixel_type_max_value()`](https://cidree.github.io/gee4r/reference/gee_pixel_type_max_value.md)
  : Returns the maximum value of the PixelType
- [`gee_pixel_type_min_value()`](https://cidree.github.io/gee4r/reference/gee_pixel_type_min_value.md)
  : Returns the minimum value of the PixelType
- [`gee_pixel_type_precision()`](https://cidree.github.io/gee4r/reference/gee_pixel_type_precision.md)
  : Returns the precision of the PixelType
- [`gee_pixel_type_uint16()`](https://cidree.github.io/gee4r/reference/gee_pixel_type_uint16.md)
  : Returns the 16-bit unsigned integer pixel type
- [`gee_pixel_type_uint32()`](https://cidree.github.io/gee4r/reference/gee_pixel_type_uint32.md)
  : Returns the 32-bit unsigned integer pixel type
- [`gee_pixel_type_uint8()`](https://cidree.github.io/gee4r/reference/gee_pixel_type_uint8.md)
  : Returns the 8-bit unsigned integer pixel type
- [`gee_terrain_aspect()`](https://cidree.github.io/gee4r/reference/gee_terrain_aspect.md)
  : Calculates aspect in degrees from a terrain DEM
- [`gee_terrain_fill_minima()`](https://cidree.github.io/gee4r/reference/gee_terrain_fill_minima.md)
  : Fills local minima
- [`gee_terrain_hill_shadow()`](https://cidree.github.io/gee4r/reference/gee_terrain_hill_shadow.md)
  : Creates a shadow band, with output 1 where pixels are illuminated
  and 0 where they are shadowed
- [`gee_terrain_hillshade()`](https://cidree.github.io/gee4r/reference/gee_terrain_hillshade.md)
  : Computes a simple hillshade from a DEM
- [`gee_terrain_products()`](https://cidree.github.io/gee4r/reference/gee_terrain_products.md)
  : Calculates slope, aspect, and a simple hillshade from a terrain DEM
- [`gee_terrain_slope()`](https://cidree.github.io/gee4r/reference/gee_terrain_slope.md)
  : Calculates slope in degrees from a terrain DEM
- [`gee_blob_string()`](https://cidree.github.io/gee4r/reference/gee_blob_string.md)
  : Returns the contents of the blob as a String
- [`gee_blob_url()`](https://cidree.github.io/gee4r/reference/gee_blob_url.md)
  : Returns the Blob's Google Cloud Storage URL
- [`gee_f_mask_fill_minima()`](https://cidree.github.io/gee4r/reference/gee_f_mask_fill_minima.md)
  : Fills local minima
- [`gee_f_mask_match_clouds()`](https://cidree.github.io/gee4r/reference/gee_f_mask_match_clouds.md)
  : Runs the FMask cloud and shadow matching
- [`gee_landsat_calibrated_radiance()`](https://cidree.github.io/gee4r/reference/gee_landsat_calibrated_radiance.md)
  : Calibrates each band of an image by applying linear transformation
  with slope \`RADIANCE_MULT_BAND...
- [`gee_landsat_path_row_limit()`](https://cidree.github.io/gee4r/reference/gee_landsat_path_row_limit.md)
  : Limits requests to an ImageCollection of Landsat scenes to return a
  controllable number of the be...
- [`gee_landsat_simple_cloud_score()`](https://cidree.github.io/gee4r/reference/gee_landsat_simple_cloud_score.md)
  : Computes a simple cloud-likelihood score in the range \[0,100\]
  using a combination of brightness, ...
- [`gee_landsat_simple_composite()`](https://cidree.github.io/gee4r/reference/gee_landsat_simple_composite.md)
  : Computes a Landsat TOA composite from a collection of raw Landsat
  scenes
- [`gee_landsat_toa()`](https://cidree.github.io/gee4r/reference/gee_landsat_toa.md)
  : Calibrates Landsat DN to TOA reflectance and brightness temperature
  for Landsat and similar data
- [`gee_sentinel2_cdi()`](https://cidree.github.io/gee4r/reference/gee_sentinel2_cdi.md)
  : Computes the Cloud Displacement Index (CDI) from a Sentinel-2 Level
  1C image
- [`gee_temporal_segmentation_c2c()`](https://cidree.github.io/gee4r/reference/gee_temporal_segmentation_c2c.md)
  : An implementation of the Composite 2 Change (C2C) algorithm
- [`gee_temporal_segmentation_ccdc()`](https://cidree.github.io/gee4r/reference/gee_temporal_segmentation_ccdc.md)
  : Implements the Continuous Change Detection and Classification
  temporal breakpoint algorithm
- [`gee_temporal_segmentation_ewmacd()`](https://cidree.github.io/gee4r/reference/gee_temporal_segmentation_ewmacd.md)
  : Exponentially Weighted Moving Average Change Detection
- [`gee_temporal_segmentation_land_trendr()`](https://cidree.github.io/gee4r/reference/gee_temporal_segmentation_land_trendr.md)
  : Landsat-based detection of Trends in Disturbance and Recovery:
  temporally segments a time-series ...
- [`gee_temporal_segmentation_land_trendr_fit()`](https://cidree.github.io/gee4r/reference/gee_temporal_segmentation_land_trendr_fit.md)
  : Interpolates a time series using a set of LandTrendr breakpoint
  years
- [`gee_temporal_segmentation_structural_change_breakpoints()`](https://cidree.github.io/gee4r/reference/gee_temporal_segmentation_structural_change_breakpoints.md)
  : Runs breakpoint detection, similar to R's strucchange::breakpoints
  function
- [`gee_temporal_segmentation_vct()`](https://cidree.github.io/gee4r/reference/gee_temporal_segmentation_vct.md)
  : Vegetation Change Tracker, an automated approach for reconstructing
  recent forest disturbance his...
- [`gee_temporal_segmentation_verdet()`](https://cidree.github.io/gee4r/reference/gee_temporal_segmentation_verdet.md)
  : Vegetation Regeneration and Disturbance Estimates through Time,
  forest change detection algorithm
- [`gee_algorithms_canny_edge_detector()`](https://cidree.github.io/gee4r/reference/gee_algorithms_canny_edge_detector.md)
  : Applies the Canny edge detection algorithm to an image
- [`gee_algorithms_cross_correlation()`](https://cidree.github.io/gee4r/reference/gee_algorithms_cross_correlation.md)
  : Gives information on the quality of image registration between two
  (theoretically) co-registered ...
- [`gee_algorithms_describe()`](https://cidree.github.io/gee4r/reference/gee_algorithms_describe.md)
  : Describes an object using a simple JSON-compatible structure
- [`gee_algorithms_hill_shadow()`](https://cidree.github.io/gee4r/reference/gee_algorithms_hill_shadow.md)
  : Creates a shadow band, with output 1 where pixels are illuminated
  and 0 where they are shadowed
- [`gee_algorithms_hough_transform()`](https://cidree.github.io/gee4r/reference/gee_algorithms_hough_transform.md)
  : Applies the Hough transform to an image
- [`gee_algorithms_if()`](https://cidree.github.io/gee4r/reference/gee_algorithms_if.md)
  : Selects one of its inputs based on a condition, similar to an
  if-then-else construct
- [`gee_algorithms_is_equal()`](https://cidree.github.io/gee4r/reference/gee_algorithms_is_equal.md)
  : Returns whether two objects are equal
- [`gee_algorithms_object_type()`](https://cidree.github.io/gee4r/reference/gee_algorithms_object_type.md)
  : Returns a string representing the type of the given object
- [`gee_algorithms_proj()`](https://cidree.github.io/gee4r/reference/gee_algorithms_proj.md)
  : Returns a Projection with the given base coordinate system and the
  given transform between projec...
- [`gee_algorithms_projection_transform()`](https://cidree.github.io/gee4r/reference/gee_algorithms_projection_transform.md)
  : Transforms the geometry of a feature to a specific projection
- [`gee_array()`](https://cidree.github.io/gee4r/reference/gee_array.md)
  : Returns an array with the given coordinates
- [`gee_blob()`](https://cidree.github.io/gee4r/reference/gee_blob.md) :
  Loads a Blob from a Google Cloud Storage URL
- [`gee_collection()`](https://cidree.github.io/gee4r/reference/gee_collection.md)
  : Returns a Collection containing the specified features
- [`gee_confusion_matrix()`](https://cidree.github.io/gee4r/reference/gee_confusion_matrix.md)
  : Creates a confusion matrix
- [`gee_date_range()`](https://cidree.github.io/gee4r/reference/gee_date_range.md)
  : Creates a DateRange with the given start (inclusive) and end
  (exclusive), which may be Dates, num...
- [`gee_error_margin()`](https://cidree.github.io/gee4r/reference/gee_error_margin.md)
  : Returns an ErrorMargin of the given type with the given value
- [`gee_pixel_type()`](https://cidree.github.io/gee4r/reference/gee_pixel_type.md)
  : Returns a PixelType of the given precision with the given limits per
  element, and an optional dim...
- [`gee_projection()`](https://cidree.github.io/gee4r/reference/gee_projection.md)
  : Returns a Projection with the given base coordinate system and the
  given transform between projec...
- [`gee_terrain()`](https://cidree.github.io/gee4r/reference/gee_terrain.md)
  : Calculates slope, aspect, and a simple hillshade from a terrain DEM
