# Making maps

gee4r draws Earth Engine images and vector data on interactive maps made
with [mapgl](https://walker-data.com/mapgl/), which uses MapLibre GL or
Mapbox GL. Earth Engine renders the tiles on its servers, so maps are
fast even for global datasets and complex computations: nothing is
downloaded to R.

The code needs Earth Engine credentials, so it is not run when building
the article. The figures are screenshots of the maps; run the code to
get the interactive versions.

``` r

library(gee4r)
gee_initialize(project = "my-project")
```

## A first map

[`gee_map()`](https://cidree.github.io/gee4r/reference/gee_map.md)
creates a map, adds an Earth Engine object as a layer and zooms to it.
The `vis` argument controls how the image is drawn: `min` and `max` set
the range of values that is stretched over the `palette` (R colour names
or hex codes).

``` r

dem <- gee_image("USGS/SRTMGL1_003")
land <- dem$updateMask(dem$gt(0)) # the sea is stored as 0

gee_map(
  land,
  vis = list(min = 0, max = 2500, palette = c("#1a9850", "#fee08b", "#d73027", "white")),
  center = c(-10, 35.5, 4.5, 44)
)
```

![](images/maps-dem.jpg)

Elevation of the Iberian Peninsula, from green lowlands to red and white
mountains, with the sea transparent

Masked pixels (here, values of 0 or less) are transparent. Global images
such as the SRTM elevation model cover the whole world, so `center`
zooms to a bounding box `c(xmin, ymin, xmax, ymax)` instead. It also
accepts sf objects and terra extents. With the default `center = TRUE`,
gee4r computes the bounds of the object on the Earth Engine servers.

## Range, legend and recommended styles

If you do not know the range of the values, `stretch = "percentile"`
sets `min` and `max` to the 2nd and 98th percentiles of the pixels in
the area of the map. `legend = TRUE` adds a legend with the same palette
and range:

``` r

gee_map(
  dem,
  vis = list(stretch = "percentile", palette = c("#1a9850", "#fee08b", "#d73027", "white")),
  name = "Elevation (m)",
  center = c(-4.5, 40, -3, 41),
  legend = TRUE
)
```

![](images/maps-legend.jpg)

Elevation of the Sierra de Guadarrama, with a legend of the computed
range

[`gee_dataset_vis()`](https://cidree.github.io/gee4r/reference/gee_dataset_vis.md)
returns the visualization that Google recommends for a dataset of the
Earth Engine catalog, ready for `vis`:

``` r

gee_map(dem, vis = gee_dataset_vis("USGS/SRTMGL1_003"), center = c(-4.5, 40, -3, 41))
```

## Classes

Land cover and other images with classes need one colour per value. For
datasets of the catalog,
[`gee_dataset_vis()`](https://cidree.github.io/gee4r/reference/gee_dataset_vis.md)
returns the classes with their colours and labels, which are also used
in the legend:

``` r

gee_map(
  gee_image("ESA/WorldCover/v200/2021"),
  vis = gee_dataset_vis("ESA/WorldCover/v200"),
  name = "Land cover",
  center = c(-4.5, 40, -3, 41),
  legend = TRUE
)
```

![](images/maps-classes.jpg)

Land cover of the Sierra de Guadarrama and Madrid, with a legend of the
classes

For your own classifications, give `classes` as a data frame with the
columns `value`, `color` and `label`. Pixels with other values are
transparent:

``` r

high <- dem$gt(1500)

gee_map(
  high,
  vis = list(classes = data.frame(value = 1, color = "firebrick", label = "Above 1500 m")),
  name = "Elevation",
  center = c(-4.5, 40, -3, 41),
  legend = TRUE
)
```

## Computed images

Any computation can be mapped: Earth Engine computes the tiles that are
visible at each zoom level. Here, a hillshade computed from the
elevation model:

``` r

hillshade <- gee_terrain_hillshade(dem)

gee_map(hillshade, vis = list(min = 0, max = 255), center = c(-4.5, 40, -3, 41))
```

![](images/maps-hillshade.jpg)

Grey hillshade of the Sierra de Guadarrama and the Madrid basin

## RGB composites

For multiband images, `bands` selects three bands for the red, green and
blue channels. This is a cloud-free median of the Sentinel-2 images of
summer 2024 around Madrid, in natural colour:

``` r

mask_clouds <- function(img) {
  scl <- img$select("SCL")
  img$updateMask(scl$neq(3)$And(scl$neq(8))$And(scl$neq(9))$And(scl$neq(10)))
}

madrid <- c(-3.9, 40.3, -3.5, 40.6)

s2 <- gee_image_collection("COPERNICUS/S2_SR_HARMONIZED") |>
  gee_collection_filter_bounds(madrid) |>
  gee_collection_filter_date("2024-06-01", "2024-09-01") |>
  gee_collection_map(mask_clouds) |>
  gee_image_collection_median()

gee_map(s2, vis = list(bands = c("B4", "B3", "B2"), min = 0, max = 3000, gamma = 1.2), center = madrid)
```

![](images/maps-s2-rgb.jpg)

Natural-colour Sentinel-2 composite of Madrid in summer 2024

Image collections are mosaicked before mapping (the last image of the
collection on top), so reduce them first, e.g. with
[`gee_image_collection_median()`](https://cidree.github.io/gee4r/reference/gee_image_collection_median.md),
to control how they are combined.

## Images by date

[`gee_map_collection()`](https://cidree.github.io/gee4r/reference/gee_map_collection.md)
adds each image of a collection as a layer named by its date, and a
control to show them one at a time. It needs mapgl 0.5.2 or later. Each
image is one request, so filter the collection first (`max_images` is 20
by default):

``` r

gee_image_collection("MODIS/061/MOD13Q1") |>
  gee_collection_filter_date("2024-01-01", "2024-06-01") |>
  gee_map_collection(
    vis = gee_dataset_vis("MODIS/061/MOD13Q1"),
    center = c(-10, 36, 4, 44),
    legend = TRUE
  )
```

![](images/maps-collection.jpg)

MODIS NDVI of the Iberian Peninsula on 1 January 2024, with a layers
control and a legend

## Vector data

Feature collections, features and geometries are drawn by Earth Engine
too, with `color`, `stroke_width` and, for points, `point_radius`:

``` r

countries <- gee_feature_collection("USDOS/LSIB_SIMPLE/2017") |>
  gee_collection_filter(gee_filter_eq("wld_rgn", "Europe"))

gee_map(countries, vis = list(color = "#0a7ea4", stroke_width = 1), center = c(-25, 34, 45, 71))
```

![](images/maps-countries.jpg)

European country borders filled in blue on a globe view

Large vector datasets are rendered as images, so they are not
interactive (no popups). Download them with
[`gee_as_sf()`](https://cidree.github.io/gee4r/reference/gee_as_sf.md)
and add them with mapgl’s vector layers when you need that.

## Several layers

[`gee_map()`](https://cidree.github.io/gee4r/reference/gee_map.md)
returns a mapgl map, and
[`gee_add_layer()`](https://cidree.github.io/gee4r/reference/gee_add_layer.md)
adds more Earth Engine layers to it. Layers are drawn in order, and
`opacity` blends them. `name` sets the layer id, which is shown in
mapgl’s layers control:

``` r

gee_map(hillshade, vis = list(min = 0, max = 255), name = "Hillshade", center = c(-4.5, 40, -3, 41)) |>
  gee_add_layer(
    land,
    vis = list(min = 500, max = 2000, palette = c("#1a9850", "#fee08b", "#d73027")),
    name = "Elevation",
    opacity = 0.5
  ) |>
  mapgl::add_layers_control(collapsible = TRUE)
```

![](images/maps-layers.jpg)

Elevation colours blended over a hillshade, with a collapsed layers
control

Layers can be hidden at the start with `visible = FALSE`, and inserted
below an existing layer with `before_id`.

## 3D terrain

[`gee_add_terrain()`](https://cidree.github.io/gee4r/reference/gee_add_terrain.md)
raises the map with the elevations of an Earth Engine image, and all the
layers are draped over it. `pitch` and `bearing` tilt and rotate the
view, and `exaggeration` makes the relief stand out. Here, Sentinel-2
images of summer 2024 over the Picos de Europa:

``` r

picos <- c(-4.95, 43.1, -4.65, 43.3)

s2_picos <- gee_image_collection("COPERNICUS/S2_SR_HARMONIZED") |>
  gee_collection_filter_bounds(picos) |>
  gee_collection_filter_date("2024-06-01", "2024-10-01") |>
  gee_collection_map(mask_clouds) |>
  gee_image_collection_median()

gee_map(
  s2_picos,
  vis = list(bands = c("B4", "B3", "B2"), min = 0, max = 2500),
  center = picos,
  pitch = 60,
  bearing = 20
) |>
  gee_add_terrain(dem, exaggeration = 1.5)
```

![](images/maps-terrain.jpg)

Tilted 3D view of the Picos de Europa in natural colour

Any elevation model in meters works, including your own assets, and
collections are mosaicked. The terrain does not work with Shiny proxies:
add it when the map is created.

## Any mapgl map

[`gee_add_layer()`](https://cidree.github.io/gee4r/reference/gee_add_layer.md)
works with any map created with mapgl, so Earth Engine layers can be
combined with the rest of mapgl’s features: other base styles, vector
layers from sf, legends, or Shiny apps (with
[`mapgl::maplibre_proxy()`](https://walker-data.com/mapgl/reference/maplibre_proxy.html)).
`fit = TRUE` zooms the map to the layer:

``` r

ndvi <- s2 |>
  gee_image_clip(madrid) |>
  gee_image_normalized_difference(c("B8", "B4"))

mapgl::maplibre(style = mapgl::carto_style("dark-matter")) |>
  gee_add_layer(ndvi, vis = list(min = 0, max = 0.8, palette = c("black", "#7fbc41", "#4d9221")), fit = TRUE) |>
  mapgl::add_continuous_legend(
    "NDVI",
    values = c(0, 0.8),
    colors = c("black", "#7fbc41", "#4d9221")
  )
```

![](images/maps-dark-ndvi.jpg)

NDVI of Madrid in green on a dark CARTO basemap, with a continuous
legend

Composites made by reducing a collection
([`median()`](https://rdrr.io/r/stats/median.html), `mosaic()`, …) have
no footprint: their bounds are the whole world, so `fit = TRUE` or
`center = TRUE` would zoom out to the globe. Clip them to your area, as
above, or give `center` a bounding box.

## Mapbox

`gee_map(engine = "mapbox")` creates a Mapbox GL map instead of a
MapLibre one. Mapbox needs an access token, read from the
`MAPBOX_PUBLIC_TOKEN` environment variable (see
[`mapgl::mapboxgl()`](https://walker-data.com/mapgl/reference/mapboxgl.html)).
Its satellite style is a good background for Earth Engine layers:

``` r

gee_map(
  ndvi,
  vis = list(min = 0.3, max = 0.8, palette = c("#ffffcc", "#41ab5d", "#004529"), opacity = 0.7),
  engine = "mapbox",
  style = mapgl::mapbox_style("satellite"),
  center = madrid
)
```

![](images/maps-mapbox.jpg)

Semi-transparent NDVI layer over Mapbox satellite imagery of Madrid

## Other mapping libraries

[`gee_tile_url()`](https://cidree.github.io/gee4r/reference/gee_tile_url.md)
returns the XYZ tile URL of an Earth Engine object, which works with any
web mapping library. For example, with leaflet:

``` r

url <- gee_tile_url(land, vis = list(min = 0, max = 2500, palette = c("#1a9850", "#fee08b", "#d73027")))

leaflet::leaflet() |>
  leaflet::addTiles() |>
  leaflet::addTiles(urlTemplate = url, attribution = "Google Earth Engine") |>
  leaflet::setView(lng = -3.7, lat = 40.4, zoom = 6)
```

![](images/maps-leaflet.jpg)

Leaflet map with the Earth Engine elevation layer over OpenStreetMap

## Tiles expire

Each call to
[`gee_map()`](https://cidree.github.io/gee4r/reference/gee_map.md),
[`gee_add_layer()`](https://cidree.github.io/gee4r/reference/gee_add_layer.md)
or
[`gee_tile_url()`](https://cidree.github.io/gee4r/reference/gee_tile_url.md)
asks Earth Engine to create a map, and its tiles are available for a
limited time (a few hours). That is fine in an interactive session or a
Shiny app, which create maps on demand, but maps saved to HTML files
(e.g. with
[`htmlwidgets::saveWidget()`](https://rdrr.io/pkg/htmlwidgets/man/saveWidget.html)
or in an R Markdown report) stop showing the Earth Engine layers after a
while. For documents that must last, take screenshots (e.g. with
webshot2) or download the data with
[`gee_as_terra()`](https://cidree.github.io/gee4r/reference/gee_as_terra.md)
and map it locally.
